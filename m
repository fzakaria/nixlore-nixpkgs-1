From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapcast: 0.27.0 -> 0.28.0; removed patch
Date: Sun, 28 Apr 2024 21:41:03 +0000
Message-ID: <305661.rc1582399298@nixpkgs.nixlore.dev>
In-Reply-To: <305661.patch.5c4361ae2fc9@nixpkgs.nixlore.dev>
References: <305661@nixpkgs.nixlore.dev> <305661.patch.5c4361ae2fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305661#discussion_r1582399298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/snapcast/default.nix b/pkgs/applications/audio/snapcast/default.nix
> @@ -9,24 +9,15 @@ assert pulseaudioSupport -> libpulseaudio != null;
> [...]
>      rev    = "v${version}";
> -    sha256 = "sha256-dlK1xQQqst4VQjioC7MZzqXwMC+JfqtvnD5lrOqGhYI=";
> +    sha256 = "sha256-XxpiLojs1TI3qM7yXS+OPcHKo6pLcfJ+Eop7GjQ4HQw=";
>    };
>  
> -  patches = [
> -    # Can be removed with next release after 0.27.0
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
