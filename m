From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: init at 4.10.0-2.24102.11
Date: Tue, 06 Feb 2024 17:30:38 +0000
Message-ID: <285645.rc1480308509@nixpkgs.nixlore.dev>
In-Reply-To: <285645.rc1480216700@nixpkgs.nixlore.dev>
References: <285645@nixpkgs.nixlore.dev> <285645.rc1480216700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285645#discussion_r1480308509
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/dotnet/vscode-csharp";
> +    description = "The language server behind C# Dev Kit for Visual Studio Code";
> +    changelog = "https://github.com/dotnet/vscode-csharp/releases/tag/v${vsVersion}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ konradmalik ];
> +    mainProgram = project;

changed to explicit
