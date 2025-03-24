From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdragon: rename -> dragon-drop (new pkg maintainer)
Date: Mon, 24 Mar 2025 13:11:00 +0000
Message-ID: <392171.rc2010154225@nixpkgs.nixlore.dev>
In-Reply-To: <392171.patch.97275788212e@nixpkgs.nixlore.dev>
References: <392171@nixpkgs.nixlore.dev> <392171.patch.97275788212e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392171#discussion_r2010154225
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragon-drop/package.nix b/pkgs/by-name/dr/dragon-drop/package.nix
> @@ -20,16 +20,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    maintainers = with maintainers; [ das_j ];
> -    mainProgram = "xdragon";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [
> +      das_j
> +      taliyahwebb
> +    ];
> +    mainProgram = "dragon-drop";

```suggestion
    mainProgram = "dragon-drop";
    platforms = lib.platforms.linux;
```
