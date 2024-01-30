From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] init kuyen-icon-theme, and antu-icon-theme
Date: Tue, 30 Jan 2024 07:03:01 +0000
Message-ID: <280874.rc1470678364@nixpkgs.nixlore.dev>
In-Reply-To: <280874.patch.211d22eccc39@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev> <280874.patch.211d22eccc39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874#discussion_r1470678364
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/kuyen-icon-theme/default.nix b/pkgs/data/icons/kuyen-icon-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "kuyen-icon-theme";
> +  version = "747e0e01";
> +
> +  src = fetchFromGitLab {
> +    owner = "froodo_alexis";
> +    repo = "kuyen-icons";
> +    rev = version;
> +    sha256 = "sha256-6BK6+6CZhcPgDNuBIF9cYXGwS414NlL+KvRdsDzziaQ=";

same here with version and hash
