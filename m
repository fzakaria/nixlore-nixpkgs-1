From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indiepass-desktop: init at unstable-2023-05-19
Date: Thu, 07 Dec 2023 12:50:17 +0000
Message-ID: <266345.rc1418916639@nixpkgs.nixlore.dev>
In-Reply-To: <266345.rc1418206768@nixpkgs.nixlore.dev>
References: <266345@nixpkgs.nixlore.dev> <266345.rc1418206768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266345#discussion_r1418916639
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/indiepass-desktop/package.nix b/pkgs/by-name/in/indiepass-desktop/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +, makeWrapper
> +, electron
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "indiepass-desktop";
> +  # 1.4.0
> +  version = "unstable-2023-05-19";

Ready, this has been solved.
