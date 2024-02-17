From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursewords: init at 1.1
Date: Sat, 17 Feb 2024 08:50:48 +0000
Message-ID: <289489.rc1493278395@nixpkgs.nixlore.dev>
In-Reply-To: <289489.patch.b6ce6ebf4262@nixpkgs.nixlore.dev>
References: <289489@nixpkgs.nixlore.dev> <289489.patch.b6ce6ebf4262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289489#discussion_r1493278395
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursewords/package.nix b/pkgs/by-name/cu/cursewords/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [
> +    python3Packages.blessed
> +  ];
> +
> +  meta = with lib; {

please add mainProgram

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
