From: "SchahinRohani" <SchahinRohani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.pulumi segmentation fault
Date: Mon, 28 Oct 2024 17:57:37 +0000
Message-ID: <351751.c2442264443@nixpkgs.nixlore.dev>
In-Reply-To: <351751@nixpkgs.nixlore.dev>
References: <351751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351751#issuecomment-2442264443
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess that's not a nix build error; it's probably a go build error related to Pulumi.

They had a similar problem here: https://github.com/pulumi/pulumi/issues/17003, but it is already fixed.

We need an update of the nix pulumi package here.

@ecarlson94
