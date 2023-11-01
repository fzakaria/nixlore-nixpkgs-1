From: "nek0" <nek0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krita: 5.1.5 -> 5.2.0
Date: Wed, 01 Nov 2023 22:57:50 +0000
Message-ID: <261138.rc1379411384@nixpkgs.nixlore.dev>
In-Reply-To: <261138.rc1363811725@nixpkgs.nixlore.dev>
References: <261138@nixpkgs.nixlore.dev> <261138.rc1363811725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261138#discussion_r1379411384
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zug/package.nix b/pkgs/by-name/zu/zug/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "arximboldi";
> +    repo = "zug";
> +    rev = "v${version}";
> +    hash = "sha256-7xTMDhPIx1I1PiYNanGUsK8pdrWuemMWM7BW+NQs2BQ=";
> +  };
> +  buildInputs = [
> +    cmake

cmake has been moved.
