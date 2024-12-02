From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains Rider 2024.3 can not resolve the dotnet sdk
Date: Mon, 02 Dec 2024 05:57:36 +0000
Message-ID: <358171.c2510644531@nixpkgs.nixlore.dev>
In-Reply-To: <358171@nixpkgs.nixlore.dev>
References: <358171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358171#issuecomment-2510644531
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other JetBrains tools, like clion also don't seem to build on NixOS 24.11:

`error: Package ‘dotnet-sdk-wrapped-7.0.410’ in /nix/store/ljk3wvwqqzbmz0pys49ii18qmsi5aibc-source/pkgs/development/compilers/dotnet/build-dotnet.nix:212 is marked as insecure, refusing to evaluate.`
