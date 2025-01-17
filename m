From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.140.2 -> 0.141.0
Date: Fri, 17 Jan 2025 03:59:53 +0000
Message-ID: <374447.rc1919521022@nixpkgs.nixlore.dev>
In-Reply-To: <374447.patch.8d6bbb81a0ea@nixpkgs.nixlore.dev>
References: <374447@nixpkgs.nixlore.dev> <374447.patch.8d6bbb81a0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374447#discussion_r1919521022
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
> @@ -7,21 +7,20 @@
>    buildPackages,
>    versionCheckHook,
>    nix-update-script,
> -  hugo,

> Also removed hugo from the arguments list as it was only used by test.version which got removed in https://github.com/NixOS/nixpkgs/commit/b9b2bb19ce0f896e9bd6169404ecf8a7e7c482cb.

Oops, sorry for forgetting to remove this. :bow:

Should we separately commit to these minor fixes?
