From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bindiff: 8-unstable-2024-11-11, binexport: 12-unstable-2024-11-01
Date: Tue, 24 Dec 2024 17:18:24 +0000
Message-ID: <355232.rc1896884813@nixpkgs.nixlore.dev>
In-Reply-To: <355232.rc1896619740@nixpkgs.nixlore.dev>
References: <355232@nixpkgs.nixlore.dev> <355232.rc1896619740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355232#discussion_r1896884813
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindiff/package.nix b/pkgs/by-name/bi/bindiff/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +      ```nix
> +        bindiff.override { enableIDA = true; }
> +      ```
> +      Note that this would render the entire package unfree and non-redistributable
> +      due to the closed-source, proprietary nature of IDA and its SDK.
> +    '';
> +    homepage = "https://zynamics.com/bindiff.html";
> +    license = with lib.licenses; [ asl20 ];

I agree :+1:
