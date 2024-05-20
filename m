From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] The Great JDK Exorcism
Date: Mon, 20 May 2024 10:44:54 +0000
Message-ID: <310466.c2120185352@nixpkgs.nixlore.dev>
In-Reply-To: <310466@nixpkgs.nixlore.dev>
References: <310466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310466#issuecomment-2120185352
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My vote (I know this is very anti-FOSS crowd) would be just to standardize on a single JDK within the nixpkgs (OpenJDK my preference) and offer all the other random variants through some overlay in nix-community. (headless, AOT, full & minimal could be offered within for the sole OpenJDK)

Just a small note (as a user of one of those variants) that at least some variants are probably needed by other packages, for example the JetBrains SDK is necessary to properly run their IDE's, so as long as those are in nixpkgs (as they should be), the JDK will also have to be.
