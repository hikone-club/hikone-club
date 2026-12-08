/* =========================================================
   히코네가족 — 최소 서비스 워커
   ---------------------------------------------------------
   안드로이드 크롬에서 '홈 화면에 추가(앱 설치)' 조건을 채우기 위해
   등록만 하는 서비스 워커입니다.

   ※ 캐시는 하지 않습니다.
     HTML·JS 를 고쳐도 예전 화면이 남지 않도록 fetch 는 그대로
     네트워크로 흘려보내는 pass-through(network-only) 입니다.
   ========================================================= */

self.addEventListener('install', function () {
  self.skipWaiting();
});

self.addEventListener('activate', function (event) {
  event.waitUntil(self.clients.claim());
});

/* 비어 있는 리스너 = 가로채지 않고 브라우저 기본 동작(네트워크)에 맡긴다.
   respondWith 를 쓰지 않으므로 캐시도, 응답 변형도 없음. */
self.addEventListener('fetch', function () {
});
