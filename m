From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: move LICENSE.txt
Date: Tue, 09 Apr 2024 08:56:59 +0000
Message-ID: <300901.c2044489298@nixpkgs.nixlore.dev>
In-Reply-To: <300901@nixpkgs.nixlore.dev>
References: <300901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300901#issuecomment-2044489298
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy I'm still getting the following error:
```log
error: builder for '/nix/store/njmga3wzlqq89an6f40bhd9c6r7k339n-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/n6f3hvb7p5f8j1j0ljxbbn07x37zk16g-orca-slicer-1.9.1/share/doc/LICENSE.txt' and `/nix/store/68b8y1a9prr97s356v2b7wmxhgfy92ri-bambu-studio-01.09.00.60/share/doc/LICENSE.txt'
       For full logs, run 'nix log /nix/store/njmga3wzlqq89an6f40bhd9c6r7k339n-home-manager-path.drv'.
```
Once I rename the bambu-studio file to something else (for example using the package name), it builds again.
-> only moving it into share/doc did not help.
The issue: wanting to have orca-slicer & bambu-studio installed at the same time.
