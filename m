From: "kranurag7" <kranurag7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k8sgpt: 0.3.30 -> 0.3.41; move to by-name
Date: Tue, 15 Oct 2024 07:05:46 +0000
Message-ID: <348479.c2413064232@nixpkgs.nixlore.dev>
In-Reply-To: <348479@nixpkgs.nixlore.dev>
References: <348479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348479#issuecomment-2413064232
X-GitHub-Login: kranurag7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know nix sets `CGO_ENABLED=1` out of the box and we are explicitly setting it to `CGO_ENABLED = 0` so not sure if removing this would help here. Can you please check this out? Generally using the default is preferred which is CGO_ENABLED=1. 

ref: https://nixos.org/manual/nixpkgs/stable/#var-go-CGO_ENABLED
