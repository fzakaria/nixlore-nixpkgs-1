From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oncall: init at 2.1.7; nixos/oncall: init
Date: Mon, 07 Apr 2025 19:37:49 +0000
Message-ID: <388723.rc2031897705@nixpkgs.nixlore.dev>
In-Reply-To: <388723.patch.4a57097af6e1@nixpkgs.nixlore.dev>
References: <388723@nixpkgs.nixlore.dev> <388723.patch.4a57097af6e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388723#discussion_r2031897705
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oncall/package.nix b/pkgs/by-name/on/oncall/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +    "oncall"
> +  ];
> +
> +  passthru = {
> +    tests = {
> +      inherit (nixosTests) oncall;
> +    };
> +    python = python;

nit inherit
