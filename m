From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix eval ".#pkgsCross.aarch64-multiplatform"` loops
Date: Wed, 18 Sep 2024 13:48:38 +0000
Message-ID: <341274.c2358525967@nixpkgs.nixlore.dev>
In-Reply-To: <341274@nixpkgs.nixlore.dev>
References: <341274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341274#issuecomment-2358525967
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can verify that it happens on 9af5bba31 with nix 2.24.6. I had to ctrl-c after it ate up 31gb of ram.
