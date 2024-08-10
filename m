From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] STC: init at 4.2
Date: Sat, 10 Aug 2024 05:50:43 +0000
Message-ID: <323686.rc1712558997@nixpkgs.nixlore.dev>
In-Reply-To: <323686.rc1702424086@nixpkgs.nixlore.dev>
References: <323686@nixpkgs.nixlore.dev> <323686.rc1702424086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323686#discussion_r1712558997
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/STC/package.nix b/pkgs/by-name/st/STC/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "stclib";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-vbFv1jPVeMQC58fVjoNlbB5w3EM/v4NGKqx0XvaJuns=";
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" ];

Had to add ` dontFixup = true;` for this to work.
