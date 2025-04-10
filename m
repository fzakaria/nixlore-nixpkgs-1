From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subfont: init at 7.2.1
Date: Thu, 10 Apr 2025 02:24:33 +0000
Message-ID: <397543.c2791388296@nixpkgs.nixlore.dev>
In-Reply-To: <397543@nixpkgs.nixlore.dev>
References: <397543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397543#issuecomment-2791388296
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use finalAttrs.version in the url

If someone was to override the version for some reason the link and hash would no longer align so I don't think it makes sense to use the version from finalAttrs in fetchurl.

[Superfluous use of finalAttrs.{pname,version} introducing overriding traps](https://github.com/NixOS/nixpkgs/issues/310373)
