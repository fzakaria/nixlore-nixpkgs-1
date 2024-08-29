From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jumper: init at 0-unstable-2024-08-26
Date: Thu, 29 Aug 2024 10:02:17 +0000
Message-ID: <337490.rc1735927129@nixpkgs.nixlore.dev>
In-Reply-To: <337490.rc1735482313@nixpkgs.nixlore.dev>
References: <337490@nixpkgs.nixlore.dev> <337490.rc1735482313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337490#discussion_r1735927129
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumper/package.nix b/pkgs/by-name/ju/jumper/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    install -Dm755 jumper -T $out/bin/jumper
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    mainProgram = "jumper";
> +    description = "Jumper helps you jump into directories and files that you frequently visit";

```suggestion
    description = "Jump into directories and files that you frequently visit";
```
