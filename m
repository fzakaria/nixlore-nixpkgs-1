From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annotator: init at 1.2.1
Date: Tue, 19 Dec 2023 13:16:32 +0000
Message-ID: <275407.rc1431391140@nixpkgs.nixlore.dev>
In-Reply-To: <275407.patch.6ac9b874e678@nixpkgs.nixlore.dev>
References: <275407@nixpkgs.nixlore.dev> <275407.patch.6ac9b874e678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275407#discussion_r1431391140
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/annotator/package.nix b/pkgs/by-name/an/annotator/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev = version;
> +    hash = "sha256-VHvznkGvrE8o9qq+ijrIStSavq46dS8BqclWEWZ8mG8=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    meson
> +    cmake

Do we really need cmake, ninja, pkg-config and meson? Usually three of the four are enough and the warnings about other missing can be ignored.
