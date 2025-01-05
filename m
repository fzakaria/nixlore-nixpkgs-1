From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lipo-go: init at 0.9.3
Date: Sun, 05 Jan 2025 09:17:02 +0000
Message-ID: <368367.rc1903228928@nixpkgs.nixlore.dev>
In-Reply-To: <368367.rc1903161338@nixpkgs.nixlore.dev>
References: <368367@nixpkgs.nixlore.dev> <368367.rc1903161338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368367#discussion_r1903228928
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lipo-go/package.nix b/pkgs/by-name/li/lipo-go/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +buildGoModule rec {
> +  pname = "lipo-go";
> +  version = "0.9.3";
> +  src = fetchFromGitHub {
> +    owner = "konoui";
> +    repo = "lipo";
> +    rev = "9d9d62f6d849922028a1aa4abde23fe29dc707ee";

Is it really necessary to build the package ? Can't we fake this value ?
