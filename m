From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: darwin: use architecture-native SDK
Date: Tue, 28 May 2024 14:50:05 +0000
Message-ID: <308432.c2135427454@nixpkgs.nixlore.dev>
In-Reply-To: <308432@nixpkgs.nixlore.dev>
References: <308432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308432#issuecomment-2135427454
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres FWIW both the `aarch64-darwin` and `x86_64-darwin` packages build and run fine on my Apple Silicon Mac. No word on whether or not this definitively fixes the issue on older SDKs, but these changes can't hurt compatibility (and they remove the gnutls hack.)
