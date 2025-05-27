From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NixOS
Date: Tue, 27 May 2025 19:10:59 +0000
Message-ID: <405651.c2913678294@nixpkgs.nixlore.dev>
In-Reply-To: <405651@nixpkgs.nixlore.dev>
References: <405651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405651#issuecomment-2913678294
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, the log says:

> Verifying udev rules using udevadm verify...

And it also complains about the specific errors. So it should be discoverable?
Not much you can throw from nix. This is part of a derivation check phase, which you can't easily read in again - reading the output would be IFD and thus disallowed in nixpkgs.
