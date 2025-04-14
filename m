From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bicep-lsp: init 0.34.44
Date: Mon, 14 Apr 2025 19:58:24 +0000
Message-ID: <397765.rc2042845882@nixpkgs.nixlore.dev>
In-Reply-To: <397765.patch.50159a84af1c@nixpkgs.nixlore.dev>
References: <397765@nixpkgs.nixlore.dev> <397765.patch.50159a84af1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397765#discussion_r2042845882
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix b/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +#    ];
> +#  extensions = with pkgs.vscode-extensions; [
> +#    ms-azuretools.vscode-bicep
> +#    ms-dotnettools.csdevkit
> +#    ms-dotnettools.csharp
> +#    ms-dotnettools.vscode-dotnet-runtime
> +#  ];
> +# };

Would rather this live in documentation somewhere, but we can include it for now.
