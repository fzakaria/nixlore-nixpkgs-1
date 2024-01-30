From: "minikN" <minikN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot load `amdgpu` after updating flake
Date: Tue, 30 Jan 2024 21:38:21 +0000
Message-ID: <285092.c1917938435@nixpkgs.nixlore.dev>
In-Reply-To: <285092@nixpkgs.nixlore.dev>
References: <285092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285092#issuecomment-1917938435
X-GitHub-Login: minikN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devusb Thanks. To be honest, I'm a little bit confused. Not sure why it needs to be present in `nixos-unstable` if I have `nixpkgs-unstable` as an input and it's present there. That is, if `nix flake update` got me to the latest commit, which it doesn't for some reason.
