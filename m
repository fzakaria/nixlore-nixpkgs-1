From: "pouya-abbassi" <pouya-abbassi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump and rename siduck76-st > st-snazzy
Date: Thu, 12 Dec 2024 10:07:03 +0000
Message-ID: <360236.rc1881765772@nixpkgs.nixlore.dev>
In-Reply-To: <360236.rc1881744636@nixpkgs.nixlore.dev>
References: <360236@nixpkgs.nixlore.dev> <360236.rc1881744636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360236#discussion_r1881765772
X-GitHub-Login: pouya-abbassi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/st-snazzy/package.nix b/pkgs/by-name/st/st-snazzy/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  gd,
> +  glib,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "st-snazzy";
> +  version = "0.8.5";

I took it from the default.nix in the original repo.
https://github.com/siduck/st/blob/main/default.nix
There's no other mention of version anywhere else in the project.
Do you suggest something like `version = "2024-09-06";` (date of the last commit)?
