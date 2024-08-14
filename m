From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parselmouth: init at 0.4.4
Date: Wed, 14 Aug 2024 14:41:58 +0000
Message-ID: <334636.rc1717066843@nixpkgs.nixlore.dev>
In-Reply-To: <334636.patch.8ce5fdc45aed@nixpkgs.nixlore.dev>
References: <334636@nixpkgs.nixlore.dev> <334636.patch.8ce5fdc45aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334636#discussion_r1717066843
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parselmouth/default.nix b/pkgs/development/python-modules/parselmouth/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ];
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "YannickJadoul";
> +    repo = "Parselmouth";
> +    # https://github.com/YannickJadoul/Parselmouth/issues/130

Could you add a short description of this issue?
