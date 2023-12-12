From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `clang-tools_17` undefined variable
Date: Tue, 12 Dec 2023 13:14:41 +0000
Message-ID: <273744.c1852014022@nixpkgs.nixlore.dev>
In-Reply-To: <273744@nixpkgs.nixlore.dev>
References: <273744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273744#issuecomment-1852014022
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're using an older version of nixpkgs that didn't have this package yet - try:
```
nix flake lock --update-input nixpkgs
```
... and then rebuild your system again.
