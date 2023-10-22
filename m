From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diffusers: init at 0.21.4
Date: Sun, 22 Oct 2023 08:33:30 +0000
Message-ID: <262469.c1774032087@nixpkgs.nixlore.dev>
In-Reply-To: <262469@nixpkgs.nixlore.dev>
References: <262469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262469#issuecomment-1774032087
X-GitHub-Login: lizelive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please enable tests? I have tried this before and had to disable many tests because they access the network.

@natsukium like all the rest of the huggingface libs?

https://github.com/NixOS/nixpkgs/blob/1e10dff0ef4c96fa8b0fbf2debf402180a23efc9/pkgs/development/python-modules/optimum/default.nix#L104-L106

it builds on nixos with all the isolation stuff turned on (i think?), but not really possible to test without access to hugingface hub.
