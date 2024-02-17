From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursewords: init at 1.1
Date: Sat, 17 Feb 2024 08:53:41 +0000
Message-ID: <289489.rc1493278894@nixpkgs.nixlore.dev>
In-Reply-To: <289489.rc1493278395@nixpkgs.nixlore.dev>
References: <289489@nixpkgs.nixlore.dev> <289489.rc1493278395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289489#discussion_r1493278894
X-GitHub-Login: danderson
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

Done.
