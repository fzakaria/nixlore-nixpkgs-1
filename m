From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-direnv should not bundle nix
Date: Tue, 28 Nov 2023 22:21:59 +0000
Message-ID: <270741.c1830852495@nixpkgs.nixlore.dev>
In-Reply-To: <270741@nixpkgs.nixlore.dev>
References: <270741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270741#issuecomment-1830852495
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you could go with the reproducability angle that `nix-direnv` should always be bundled with the known-working version of `nix`. But I would argue that it's far worse to have your system managed by two (widely) different versions of nix.
