From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] cosmic-*: update maintainers to COSMIC team
Date: Thu, 10 Apr 2025 20:43:29 +0000
Message-ID: <397791.rc2038299052@nixpkgs.nixlore.dev>
In-Reply-To: <397791.patch.f6f4d140a8d8@nixpkgs.nixlore.dev>
References: <397791@nixpkgs.nixlore.dev> <397791.patch.f6f4d140a8d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397791#discussion_r2038299052
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
> @@ -88,11 +88,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      description = "Applets for the COSMIC Desktop Environment";
>      license = lib.licenses.gpl3Only;
> -    maintainers = with lib.maintainers; [
> -      qyliss
> -      nyabinary
> -      HeitorAugustoLN
> -    ];
> +    maintainers = lib.teams.cosmic;

Actually 

```suggestion
    maintainers = lib.teams.cosmic.members;
```

You can verify with a Nix repl
