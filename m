From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter-alia: init at 0-unstable-2024-01-12
Date: Mon, 07 Apr 2025 20:30:07 +0000
Message-ID: <396746.rc2031964338@nixpkgs.nixlore.dev>
In-Reply-To: <396746.patch.5bb820b071dc@nixpkgs.nixlore.dev>
References: <396746@nixpkgs.nixlore.dev> <396746.patch.5bb820b071dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396746#discussion_r2031964338
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inter-alia/package.nix b/pkgs/by-name/in/inter-alia/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "inter-alia";
> +  version = "0-unstable-2024-01-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "Shavian-info";
> +    repo = "interalia";
> +    rev = "5d182c4eb5511fec3879646c8b44c79ba338d53e";
> +    sha256 = "sha256-q93cCrbKc72CH/2ybJPDY5wkUZvFyCKoyQe6WhL+kAU=";

this should be a hash not sha256
