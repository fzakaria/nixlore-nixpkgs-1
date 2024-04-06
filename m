From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buckle: init at 1.1.0
Date: Sat, 06 Apr 2024 14:52:24 +0000
Message-ID: <302007.rc1554623793@nixpkgs.nixlore.dev>
In-Reply-To: <302007.patch.0b1a9f74ddb9@nixpkgs.nixlore.dev>
References: <302007@nixpkgs.nixlore.dev> <302007.patch.0b1a9f74ddb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302007#discussion_r1554623793
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buckle/package.nix b/pkgs/by-name/bu/buckle/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    "--skip=test_buck2_latest"
> +    "--skip=test_buck2_specific_version"
> +  ];
> +
> +  meta = with lib; {
> +    description = " A buck2 launcher ";
> +    homepage = "https://github.com/benbrittain/buckle";
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
