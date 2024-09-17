From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inputmodule: init inputmodule-control (pkg), init inputmodule (module)
Date: Tue, 17 Sep 2024 04:31:23 +0000
Message-ID: <307293.rc1762271139@nixpkgs.nixlore.dev>
In-Reply-To: <307293.patch.bcab2a1246c5@nixpkgs.nixlore.dev>
References: <307293@nixpkgs.nixlore.dev> <307293.patch.bcab2a1246c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307293#discussion_r1762271139
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inputmodule-control/package.nix b/pkgs/by-name/in/inputmodule-control/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    description = "CLI tool to control Framework input modules like the LED matrix";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    mainProgram = "inputmodule-control";
> +    homepage = "https://github.com/FrameworkComputer/inputmodule-rs";
> +    downloadPage = "https://github.com/FrameworkComputer/inputmodule-rs/releases/tag/${src.rev}";
> +    changelog = "https://github.com/FrameworkComputer/inputmodule-rs/releases/tag/${src.rev}";
> +    maintainers = with maintainers; [ Kitt3120 ];

```suggestion
  meta = {
    description = "CLI tool to control Framework input modules like the LED matrix";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    mainProgram = "inputmodule-control";
    homepage = "https://github.com/FrameworkComputer/inputmodule-rs";
    downloadPage = "https://github.com/FrameworkComputer/inputmodule-rs/releases/tag/${src.rev}";
    changelog = "https://github.com/FrameworkComputer/inputmodule-rs/releases/tag/${src.rev}";
    maintainers = with lib.maintainers; [ Kitt3120 ];
```
