From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Fri, 01 Dec 2023 11:21:35 +0000
Message-ID: <269551.c1835919775@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1835919775
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu I’m not sure to understand, are you in favor of removing completely the error message in favor of a link, or do you want both the current message + a link?

Personally, I’d be in favor of adding both if such a resource were existing, but I’d be against removing the current message that I find short and helpful (notably, mentioning nix-ld is a good point since it is by far the simpler solutions for people not wanting to learn how to package stuff in NixOs). A link alone has several issues: first it requires an additional level of indirection, it requires internet, takes time to load (especially on slow connections given the huge size of the manual), is harder to spot in logs, and quite often it ends up being a 404 error…
