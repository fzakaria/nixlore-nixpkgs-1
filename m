From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: H2O support, H2O + Ejabberd + `runTest`
Date: Wed, 02 Apr 2025 10:01:02 +0000
Message-ID: <385040.c2772065662@nixpkgs.nixlore.dev>
In-Reply-To: <385040@nixpkgs.nixlore.dev>
References: <385040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385040#issuecomment-2772065662
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix run nixpkgs#curlHTTP3 -- --head --http3-only https://social.toastal.in.th
HTTP/3 302 
server: h2o/2.3.0-DEV
date: Wed, 02 Apr 2025 09:37:06 GMT
x-powered-by: PHP/8.4.5
location: //social.toastal.in.th/news
content-type: text/html; charset=UTF-8
content-security-policy: default-src 'self'; img-src 'self' aesgcm: data: https:; media-src 'self' aesgcm: https:; script-src 'self' 'unsafe-eval' 'unsafe-inline'; style-src 'self' 'unsafe-inline'
```

Working in production & now with HTTP/3 support from #388953
