From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option: doesn't work for some options
Date: Wed, 11 Jun 2025 08:36:08 +0000
Message-ID: <414131.c2961735285@nixpkgs.nixlore.dev>
In-Reply-To: <414131@nixpkgs.nixlore.dev>
References: <414131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414131#issuecomment-2961735285
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work fine on my end, which somehow confuses me even more...

@Aleksanaa: hm, wouldn't it still end up in the `config` tree since ultimately the module still declares it [as an enable option][1]? Not sure I see why it wouldn't end up there (but clearly on some systems it doesn't?)

[1]: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/installer/tools/tools.nix#L298-L301
