From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mediasynclite 0.4.2 -> cleanup
Date: Sat, 23 Aug 2025 14:02:35 +0000
Message-ID: <368448.c3217019909@nixpkgs.nixlore.dev>
In-Reply-To: <368448@nixpkgs.nixlore.dev>
References: <368448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368448#issuecomment-3217019909
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 368448`
Commit: [`4c4a34d50d11f517e6ac9cf0b496aeb8f7e4c649`](https://github.com/NixOS/nixpkgs/commit/4c4a34d50d11f517e6ac9cf0b496aeb8f7e4c649) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c4a34d50d11f517e6ac9cf0b496aeb8f7e4c649..pull/368448/head))
Merge: [`36d8ad0e6e9fcafbf57d6e3d22f58748df98053e`](https://github.com/NixOS/nixpkgs/commit/36d8ad0e6e9fcafbf57d6e3d22f58748df98053e)

Logs: https://github.com/c4patino/nixpkgs-review-gha/actions/runs/17176254011

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mediasynclite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mediasynclite

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mediasynclite

---

Error logs: `x86_64-darwin`

mediasynclite
<pre>      |   ^
/nix/store/nllwkirra47hcwv4zj94qb63sz7r317y-curl-8.14.1-dev/include/curl/curl.h:1124:43: note: expanded from macro &#x27;CURLOPTDEPRECATED&#x27;
 1124 | #define CURLOPTDEPRECATED(na,t,nu,v,m) na CURL_DEPRECATED(v,m) = t + nu
      |                                           ^
/nix/store/nllwkirra47hcwv4zj94qb63sz7r317y-curl-8.14.1-dev/include/curl/curl.h:44:18: note: expanded from macro &#x27;CURL_DEPRECATED&#x27;
   44 |   __attribute__((deprecated(&quot;since &quot; # version &quot;. &quot; message)))
      |                  ^
../src/tools.c:748:9: warning: &#x27;curl_formfree&#x27; is deprecated: since 7.56.0. Use curl_mime_free() [-Wdeprecated-declarations]
  748 |         curl_formfree(post);
      |         ^
/nix/store/nllwkirra47hcwv4zj94qb63sz7r317y-curl-8.14.1-dev/include/curl/curl.h:2672:18: note: &#x27;curl_formfree&#x27; has been explicitly marked deprecated here
 2672 | CURL_EXTERN void CURL_DEPRECATED(7.56.0, &quot;Use curl_mime_free()&quot;)
      |                  ^
/nix/store/nllwkirra47hcwv4zj94qb63sz7r317y-curl-8.14.1-dev/include/curl/curl.h:44:18: note: expanded from macro &#x27;CURL_DEPRECATED&#x27;
   44 |   __attribute__((deprecated(&quot;since &quot; # version &quot;. &quot; message)))
      |                  ^
19 warnings and 1 error generated.
make[1]: *** [Makefile:38: tools.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-build-mediasynclite-0.4.2.drv-7178-1193961941/source/src&#x27;
make: *** [Makefile:12: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mediasynclite

---

Error logs: `aarch64-darwin`

mediasynclite
<pre>      |   ^
/nix/store/lfmmix1810nsl1q3930mpm264n5c2ray-curl-8.14.1-dev/include/curl/curl.h:1124:43: note: expanded from macro &#x27;CURLOPTDEPRECATED&#x27;
 1124 | #define CURLOPTDEPRECATED(na,t,nu,v,m) na CURL_DEPRECATED(v,m) = t + nu
      |                                           ^
/nix/store/lfmmix1810nsl1q3930mpm264n5c2ray-curl-8.14.1-dev/include/curl/curl.h:44:18: note: expanded from macro &#x27;CURL_DEPRECATED&#x27;
   44 |   __attribute__((deprecated(&quot;since &quot; # version &quot;. &quot; message)))
      |                  ^
../src/tools.c:748:9: warning: &#x27;curl_formfree&#x27; is deprecated: since 7.56.0. Use curl_mime_free() [-Wdeprecated-declarations]
  748 |         curl_formfree(post);
      |         ^
/nix/store/lfmmix1810nsl1q3930mpm264n5c2ray-curl-8.14.1-dev/include/curl/curl.h:2672:18: note: &#x27;curl_formfree&#x27; has been explicitly marked deprecated here
 2672 | CURL_EXTERN void CURL_DEPRECATED(7.56.0, &quot;Use curl_mime_free()&quot;)
      |                  ^
/nix/store/lfmmix1810nsl1q3930mpm264n5c2ray-curl-8.14.1-dev/include/curl/curl.h:44:18: note: expanded from macro &#x27;CURL_DEPRECATED&#x27;
   44 |   __attribute__((deprecated(&quot;since &quot; # version &quot;. &quot; message)))
      |                  ^
19 warnings and 1 error generated.
make[1]: *** [Makefile:38: tools.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-build-mediasynclite-0.4.2.drv-5031-1585010922/source/src&#x27;
make: *** [Makefile:12: all] Error 2</pre>
