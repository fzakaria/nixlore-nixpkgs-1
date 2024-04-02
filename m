From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: move LICENSE.txt
Date: Tue, 02 Apr 2024 08:47:33 +0000
Message-ID: <300901.c2031423715@nixpkgs.nixlore.dev>
In-Reply-To: <300901@nixpkgs.nixlore.dev>
References: <300901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300901#issuecomment-2031423715
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following build error I had when adding both packages to my packages:

```log
error: builder for '/nix/store/3yklk49a5da9if3xy33si5rvmn1h9kgp-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/fc263l44cy64qhrl070h4jdii275fpv5-orca-slicer-1.9.1/LICENSE.txt' and `/nix/store/8qx645jzl5r469vp0csxpf424wr95pym-bambu-studio-01.08.04.51/LICENSE.txt'
```
