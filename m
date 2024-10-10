From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-mdeditor: patch out polyfill.io usage, bump KaTeX
Date: Thu, 10 Oct 2024 12:36:40 +0000
Message-ID: <347565.r2360180756@nixpkgs.nixlore.dev>
In-Reply-To: <347565@nixpkgs.nixlore.dev>
References: <347565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347565#pullrequestreview-2360180756
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since the change is in a non merged upstream PR the patch should be vendored in nixpkgs so we can be sure it does not disappear.

Also the upstream PR likely require some changes, the URLs used as a replacement do not seem to work:
```
$ curl https://cdn.jsdelivr.net/npm/katex@0.3.0/dist/katex.min.css
Couldn't find the requested file /dist/katex.min.css in katex.
$ curl https://cdn.jsdelivr.net/npm/katex@0.3.0/dist/katex.min.js
Couldn't find the requested file /dist/katex.min.js in katex.
```
