From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authy: remove
Date: Mon, 22 Apr 2024 07:46:59 +0000
Message-ID: <305268.c2068712572@nixpkgs.nixlore.dev>
In-Reply-To: <305268@nixpkgs.nixlore.dev>
References: <305268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305268#issuecomment-2068712572
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please also remove this:
> 
> ```
> ./pkgs/test/config.nix:              tempAllow pkgs.authy "2.1.0" [ "electron-9.4.4" ];
> ```

looks like there was only this package in the file. I've removed the file itself and its respective reference. Thanks for catching it.
