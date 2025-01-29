From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.onnxsim: init at 0.4.36
Date: Wed, 29 Jan 2025 18:46:05 +0000
Message-ID: <376133.c2622552828@nixpkgs.nixlore.dev>
In-Reply-To: <376133@nixpkgs.nixlore.dev>
References: <376133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376133#issuecomment-2622552828
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

^Exactly, I was imagining cherry picking from my fork. You'd want to remove your own commit before doing this.

> Should we enable tests? Some of them seems to use high resources.

I had a look at this and got this working after a few workarounds: https://github.com/acairncross/nixpkgs/blob/8155024005a66c3649fa1bde8b54e2c58dee5d7e/pkgs/development/python-modules/onnxsim/default.nix

I'm not sure whether it's worth it - the version check and Python import check will probably catch most build related errors, so I'd be inclined to say it's unnecessary.
