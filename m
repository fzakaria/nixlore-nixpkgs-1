From: "hexedrevii" <hexedrevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains Rider 2024.3 can not resolve the dotnet sdk
Date: Sat, 30 Nov 2024 15:05:07 +0000
Message-ID: <358171.c2508989785@nixpkgs.nixlore.dev>
In-Reply-To: <358171@nixpkgs.nixlore.dev>
References: <358171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358171#issuecomment-2508989785
X-GitHub-Login: hexedrevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to not work anymore.
Dotnet 7 is EOL and nix will refuse to build Rider unless we allow insecure packages.
