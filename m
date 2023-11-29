From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-direnv should not bundle nix
Date: Wed, 29 Nov 2023 07:59:59 +0000
Message-ID: <270741.c1831393844@nixpkgs.nixlore.dev>
In-Reply-To: <270741@nixpkgs.nixlore.dev>
References: <270741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270741#issuecomment-1831393844
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Historically we needed this because we had to pass in a nix version that can work with flakes.
Now that all reasonable installations should use a new enough version of nix, we could reconsider this choice.
Whatever we decide on, it should be also made consistent in the home-manager module.
