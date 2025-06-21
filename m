From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: Add meta.tests
Date: Sat, 21 Jun 2025 18:51:30 +0000
Message-ID: <413892.rc2160117237@nixpkgs.nixlore.dev>
In-Reply-To: <413892.rc2160090497@nixpkgs.nixlore.dev>
References: <413892@nixpkgs.nixlore.dev> <413892.rc2160090497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413892#discussion_r2160117237
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -879,4 +879,9 @@ in
>      thoughtpolice
>      danbst
>    ];
> +  meta.tests =
> +    { nixosTests }:
> +    {
> +      inherit (nixosTests) postgresql;
> +    };

Maybe the `postgresql` name is useful? I'll commit this to keep it simple though.
