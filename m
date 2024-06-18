From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartcat: init at 1.3.0
Date: Tue, 18 Jun 2024 16:36:49 +0000
Message-ID: <320821.rc1644765122@nixpkgs.nixlore.dev>
In-Reply-To: <320821.patch.97151c421304@nixpkgs.nixlore.dev>
References: <320821@nixpkgs.nixlore.dev> <320821.patch.97151c421304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320821#discussion_r1644765122
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartcat/package.nix b/pkgs/by-name/sm/smartcat/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "A cat-like command to integrate large language models into the command line";
> +    homepage = "https://github.com/efugier/smartcat";
> +    changelog = "https://github.com/efugier/smartcat/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    mainProgram = "sc";
> +    maintainers = with maintainers; [ lpchaim ];

```suggestion
    license = lib.licenses.asl20;
    platforms = lib.platforms.unix;
    mainProgram = "sc";
    maintainers = with lib.maintainers; [ lpchaim ];
```
