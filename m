From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliae: init at 0.22.1
Date: Mon, 02 Sep 2024 23:06:34 +0000
Message-ID: <339118.rc1741278797@nixpkgs.nixlore.dev>
In-Reply-To: <339118.patch.4ed45e0921f8@nixpkgs.nixlore.dev>
References: <339118@nixpkgs.nixlore.dev> <339118.patch.4ed45e0921f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339118#discussion_r1741278797
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliae/package.nix b/pkgs/by-name/al/aliae/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Cross shell and platform alias management";
> +    mainProgram = "aliae";
> +    homepage = "https://aliae.dev";
> +    changelog = "https://github.com/JanDeDobbeleer/aliae/releases/tag/v${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ vedantmgoyal9 ];

```suggestion
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ vedantmgoyal9 ];
```
