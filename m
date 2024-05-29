From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: nvidia prime busid option missing info
Date: Wed, 29 May 2024 06:54:43 +0000
Message-ID: <315450.c2136670620@nixpkgs.nixlore.dev>
In-Reply-To: <315450@nixpkgs.nixlore.dev>
References: <315450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315450#issuecomment-2136670620
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI it can also take a _domain_ value, as per [`xorg.conf(5)`](https://man.archlinux.org/man/xorg.conf.5.en#BusID).

BTW, I've [written a tool](https://github.com/eclairevoyant/pcids) to help display the correct ID(s), that people may find useful. It has handling for such PCI domains.

```sh
nix --experimental-features "flakes nix-command" run github:eclairevoyant/pcids
```

If people do find it useful, I could PR it to nixpkgs, so that it could be referenced in the options' descriptions.
