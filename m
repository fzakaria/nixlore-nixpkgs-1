From: "CryoMyst" <CryoMyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` does not properly support subattributes
Date: Sun, 08 Sep 2024 01:05:11 +0000
Message-ID: <336082.c2336501569@nixpkgs.nixlore.dev>
In-Reply-To: <336082@nixpkgs.nixlore.dev>
References: <336082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336082#issuecomment-2336501569
X-GitHub-Login: CryoMyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed https://github.com/NixOS/nixpkgs/pull/320462
> '--flake' cannot be used with '--file' or '--attr'"

Would it make sense to extend it so this only works when --flake and --attr are specified together?

`nixos-rebuild --flake . --attr nixosConfigurations.group.system`
