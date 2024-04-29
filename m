From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Mon, 29 Apr 2024 06:26:07 +0000
Message-ID: <303669.rc1582589186@nixpkgs.nixlore.dev>
In-Reply-To: <303669.rc1581846246@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev> <303669.rc1581846246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#discussion_r1582589186
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,13 +1,72 @@
> [...]
> -    version = "4.0.0.dev10";
> +    version = "4.0.0.dev12";
> +
> +    pyproject = true;
>  
>      meta = with lib; {
> +      mainProgram = "plover";
>        broken = stdenv.isDarwin;

As you suggested, I've removed `platform.darwin` from the intermediate packages.
