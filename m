From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-initrd: use closureInfo again
Date: Thu, 13 Feb 2025 17:32:57 +0000
Message-ID: <372931.c2657299391@nixpkgs.nixlore.dev>
In-Reply-To: <372931@nixpkgs.nixlore.dev>
References: <372931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372931#issuecomment-2657299391
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @philiptaron how do you see that it triggers: [NixOS/nix#11503](https://github.com/NixOS/nix/issues/11503) ?

Jörg, @Mic92, My evidence is circumstantial: most triggers of this bug cause `curl` to be erroneously redownloaded, and that's what I saw here when running the `nixosTests.installer.simple` test. Per Will, @ElvishJerricco, there are multiple ways to hit that, and my sniff test failed in this instance.
