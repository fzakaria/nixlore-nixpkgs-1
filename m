From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyobjc-core: init at 10.3.1
Date: Wed, 27 Nov 2024 18:17:18 +0000
Message-ID: <358063.c2504534305@nixpkgs.nixlore.dev>
In-Reply-To: <358063@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063#issuecomment-2504534305
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> http://0x0.st/XRPf.txt

Thank you. Nothing odd jumps out at me except the failure you're getting that I'm not.

Our systems are slightly different:
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/csfywra6032psdbgna9qcbdads87gmzw-source`
 
I see a different nix version and a different sandbox default. Probably nothing, but at this point these are the few clues out there.

I'm continuing to work out where the segfault is happening so this can, hopefully, be run as a hermetic build. I'm hoping that will handle whatever outside influence is breaking one build while allowing the other.
