From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Thu, 07 Dec 2023 15:42:35 +0000
Message-ID: <271586.c1845577919@nixpkgs.nixlore.dev>
In-Reply-To: <271586@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#issuecomment-1845577919
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fabaff elasticsearch does not build like that, and it is at the same version as elasticsearch8, so having both packages is rather pointless.

As far as I remember was `elasticsearch8` introduced when `elasticsearch` was still at 7.x. Would make sense to remove one.

Sorry for the new build failure. Will fix [c899467](https://github.com/NixOS/nixpkgs/pull/271586/commits/c899467efe4b92b844ea4c6c2f613e311ddc97fa).
