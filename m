From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Tue, 06 Aug 2024 01:06:31 +0000
Message-ID: <326102.c2270173883@nixpkgs.nixlore.dev>
In-Reply-To: <326102@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#issuecomment-2270173883
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @auroraanna - so we leave it as it is? Is this PR ready to proceed? At the moment I use
> 
> ```shell
> nix run github:nixos/nixpkgs/pull/326102/head#filius --extra-experimental-features "nix-command flakes"
> ```
> 
> which is sort of ok, but of course would be better to have it in the standard packages.

you can also `nix profile install .#filius` on your branch. but yeah, we should get this merged.
