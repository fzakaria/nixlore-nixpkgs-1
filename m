From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: swiftly
Date: Tue, 24 Sep 2024 09:02:40 +0000
Message-ID: <326073.c2370691828@nixpkgs.nixlore.dev>
In-Reply-To: <326073@nixpkgs.nixlore.dev>
References: <326073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326073#issuecomment-2370691828
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going meta here: would this package make sense on Nix? 

i.e. we would be downloading toolchains that may not generate reproducible builds, or that link against non-store dylibs (unless patched)?
