From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stravaweblib: init at 0.0.8
Date: Mon, 28 Oct 2024 16:04:32 +0000
Message-ID: <350041.rc1819339864@nixpkgs.nixlore.dev>
In-Reply-To: <350041.rc1818077916@nixpkgs.nixlore.dev>
References: <350041@nixpkgs.nixlore.dev> <350041.rc1818077916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350041#discussion_r1819339864
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stravaweblib/default.nix b/pkgs/development/python-modules/stravaweblib/default.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  arrow,

> It was previously introduced in nixpkgs, but currrently disabled in [this issue](https://github.com/NixOS/nixpkgs/issues/332695) because some people want to use a CLI frontend.

Thanks for the link!
