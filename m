From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 29 Jul 2024 14:26:27 +0000
Message-ID: <328247.rc1695337128@nixpkgs.nixlore.dev>
In-Reply-To: <328247.patch.5ed0e25be8c2@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.patch.5ed0e25be8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1695337128
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/prefetch.sh b/pkgs/development/python-modules/triton/prefetch.sh

AFAIU this was used for updating the bin hashes before (@GaetanLepage correct me if I'm wrong). I don't see what alternative is being introduced or the explanation why it's no longer necessary
