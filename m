From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pik: init at 0.9.0
Date: Sun, 03 Nov 2024 19:06:52 +0000
Message-ID: <350269.rc1827046634@nixpkgs.nixlore.dev>
In-Reply-To: <350269.rc1826954912@nixpkgs.nixlore.dev>
References: <350269@nixpkgs.nixlore.dev> <350269.rc1826954912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350269#discussion_r1827046634
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pik/package.nix b/pkgs/by-name/pi/pik/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-a7mqtxZMJl8zR8oCfuGNAiT5MEAmNpbDLSgi8A6FfPA=";
> +
> +  passthru.tests.version = testers.testVersion { package = pik; };
> +
> +  meta = {
> +    description = "Process Interactive Kill";

Well I agree it's not great english, but it's the description on the repo so I thought it made more sense, and it kinda explains why it's named `pik` `¯\_(ツ)_/¯`
