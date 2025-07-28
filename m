From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmidimon: init at 1.4.1
Date: Mon, 28 Jul 2025 02:29:51 +0000
Message-ID: <383204.rc2234421857@nixpkgs.nixlore.dev>
In-Reply-To: <383204.rc2234000768@nixpkgs.nixlore.dev>
References: <383204@nixpkgs.nixlore.dev> <383204.rc2234000768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383204#discussion_r2234421857
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmidimon/package.nix b/pkgs/by-name/km/kmidimon/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "1.4.1";
> +  src = fetchFromGitHub {
> +    owner = "pedrolcl";
> +    repo = "kmidimon";
> +    tag = "RELEASE_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
> +    hash = "sha256-cITRv/k7NJvTPJYNjDXb21ctr69ThIJppmBwrmj7O74=";
> +  };
> +

Done
