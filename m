From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tplay: init at 0.45
Date: Tue, 07 Nov 2023 17:02:40 +0000
Message-ID: <266041.rc1385261166@nixpkgs.nixlore.dev>
In-Reply-To: <266041@nixpkgs.nixlore.dev>
References: <266041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266041#discussion_r1385261166
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tp/tplay/package.nix b/pkgs/by-name/tp/tplay/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    owner = "maxcurzi";
> +    repo = pname;
> +    rev =  "v${version}";
> +    hash = "sha256-qt5I5rel88NWJZ6dYLCp063PfVmGTzkUUKgF3JkhLQk=";
> +  };
> +
> +  cargoHash = "sha256-jgUKGV2Yg8+iF2wQZd1Z+QFfyJmywVTFVECUs+TK8zA=";
> +  cargoPatches = [ ./cargo.diff ];

Any explanations for the 2000+ lines patch?
