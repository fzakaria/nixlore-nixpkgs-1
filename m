From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Mon, 26 Aug 2024 15:27:16 +0000
Message-ID: <337490.rc1731421339@nixpkgs.nixlore.dev>
In-Reply-To: <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.patch.199acd6d8c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1731421339
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Jumper helps you jumping into directories and files that you frequently visit";
> +    homepage = "https://github.com/homerours/jumper";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ camerondugan ];

```suggestion
    maintainers = with lib.maintainers; [ camerondugan ];
    platforms = lib.platforms.unix; # not sure. please change this to the actual list of platforms jumper supports and builds on.
```
