From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flif: init at 0.4; wuimg: init at 1.3
Date: Tue, 26 Aug 2025 15:28:43 +0000
Message-ID: <412656.rc2301375521@nixpkgs.nixlore.dev>
In-Reply-To: <412656.patch.04cf583ae2a0@nixpkgs.nixlore.dev>
References: <412656@nixpkgs.nixlore.dev> <412656.patch.04cf583ae2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412656#discussion_r2301375521
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flif/package.nix b/pkgs/by-name/fl/flif/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  outputs = [
> +    "out"
> +    "dev"
> +    "man"
> +  ];
> +
> +  meta = with lib; {

Prefer to avoid `with lib` here.
