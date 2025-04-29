From: "xavicampa" <xavicampa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Tue, 29 Apr 2025 10:39:26 +0000
Message-ID: <402079.c2838278903@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2838278903
X-GitHub-Login: xavicampa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can a package with failing tests reach the stable nixpkgs channel? Honest question, I'm relatively new to nix and I always thought that this sort of issue could only happen in the unstable channel.
My workaround was `nix-channel --rollback` to go back to my last working version of the (stable) channel.
