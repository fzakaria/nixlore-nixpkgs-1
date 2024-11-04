From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-absorb: 0.6.15 -> 0.6.16
Date: Mon, 04 Nov 2024 13:40:45 +0000
Message-ID: <353579.rc1827751248@nixpkgs.nixlore.dev>
In-Reply-To: <353579.patch.b6d859feaee1@nixpkgs.nixlore.dev>
References: <353579@nixpkgs.nixlore.dev> <353579.patch.b6d859feaee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353579#discussion_r1827751248
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-absorb/default.nix b/pkgs/applications/version-management/git-absorb/default.nix
> @@ -2,20 +2,20 @@
> [...]
>      rev = "refs/tags/${version}";
> -    hash = "sha256-7Y/gEym+29lTwJ7FbuvOqzbiMSzrY9f5IPhtvIJUKbU=";
> +    hash = "sha256-5ZCCrq/mc9FAjl7AMbuQyRak5sL1dG3qWnrdNzUu4Ss=";
>    };
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security ];

Please switch to the new darwin sdk pattern: https://discourse.nixos.org/t/the-darwin-sdks-have-been-updated/55295
