From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Tue, 18 Mar 2025 16:33:48 +0000
Message-ID: <374527.rc2001478162@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.2cb408c0b029@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.2cb408c0b029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r2001478162
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-gcg/package.nix b/pkgs/by-name/sc/scipopt-gcg/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    )
> +  '';
> +  doCheck = true;
> +  meta = {
> +    maintainers = with lib.maintainers; [ fettgoenner ];
> +    description = "Branch-and-Price & Column Generation for Everyone";
> +    license = lib.licenses.lgpl3;
> +    homepage = "https://gcg.zib.de";

```suggestion
    homepage = "https://gcg.zib.de";
    mainProgram = "gcg";
```
