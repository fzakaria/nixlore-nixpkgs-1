From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csharp: debugging does not start in vscode for dotnet console application
Date: Fri, 02 May 2025 22:48:58 +0000
Message-ID: <398984.c2848236756@nixpkgs.nixlore.dev>
In-Reply-To: <398984@nixpkgs.nixlore.dev>
References: <398984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398984#issuecomment-2848236756
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, considering they are self-contained binaries, I have to replicate the same we do for the binary-based .NET SDK:

https://github.com/NixOS/nixpkgs/blob/cb9d72cd420d92db89144999679b4e2d3bf84c0d/pkgs/development/compilers/dotnet/build-dotnet.nix#L169-L182

I'll experiment with adding these to the build script to see if it works.
