From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix.settings.preallocate-contents` is not enabled by default
Date: Sun, 14 Jul 2024 22:46:17 +0000
Message-ID: <327210.c2227507180@nixpkgs.nixlore.dev>
In-Reply-To: <327210@nixpkgs.nixlore.dev>
References: <327210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327210#issuecomment-2227507180
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per [the nix reference manual](https://nix.dev/manual/nix/2.22/command-ref/conf-file.html#conf-preallocate-contents), `preallocate-contents` is false by default in nix. We should not have surprising defaults downstream in nixpkgs, so changing the default should be discussed upstream in [the nix repo](https://github.com/NixOS/nix).
