From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vscode extension ms-dotnettools.csdevkit
Date: Sat, 22 Jun 2024 05:12:20 +0000
Message-ID: <270423.c2183799539@nixpkgs.nixlore.dev>
In-Reply-To: <270423@nixpkgs.nixlore.dev>
References: <270423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270423#issuecomment-2183799539
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pluiedev it does not work without https://github.com/nix-community/nix-vscode-extensions

Either `ms-dotnettools.csdevkit` and `ms-dotnettools.csharp` need both to be moved there, or the `.vscode-dotnet-runtime` should be moved here (imho preferred considering importance for .NET ecosystem on NixOS).
