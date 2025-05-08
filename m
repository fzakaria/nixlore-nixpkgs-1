From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Thu, 08 May 2025 15:23:21 +0000
Message-ID: <405282.c2863446245@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#issuecomment-2863446245
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say this is an issue with your own packages, not `combinePackages`. You should be wrapping them the same way they are in nixpkgs.

OK, valid argument, but could you provide some example how to do that?
It's not clear at all to me how to provide a URL such like https://dotnetcli.azureedge.net/dotnet/Sdk/9.0.203/dotnet-sdk-9.0.203-osx-x64.tar.gz and build a proper nixpkgs-like SDK with nix-support folder etc.
Unless I'm wrong, simple `override` is not nearly enough for it.
