From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenly-cli: init at 0.2.3
Date: Wed, 29 Nov 2023 16:40:07 +0000
Message-ID: <270678.rc1409580927@nixpkgs.nixlore.dev>
In-Reply-To: <270678.rc1409578886@nixpkgs.nixlore.dev>
References: <270678@nixpkgs.nixlore.dev> <270678.rc1409578886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270678#discussion_r1409580927
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screenly-cli/package.nix b/pkgs/by-name/sc/screenly-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  cargoPatches = [
> +    (fetchpatch {
> +      url = "https://github.com/Screenly/cli/commit/898bd2e5e3a9653e3c3dde17e951469885734c40.patch";
> +      hash = "sha256-Cqc1PHRhgS3zK19bSqpU2v+R3jSlOY6oaLJXpUy6+50=";
> +      includes = [ "Cargo.lock" ];
> +    })
> +  ];

I realize you've already been ask to change this to use `fetchpatch`, which mean I'll be happy if you just put a comment explaining why you're applying this particular patch and a link to the PR.
