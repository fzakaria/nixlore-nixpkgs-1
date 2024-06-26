From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `python3Packages.flax`
Date: Wed, 26 Jun 2024 06:56:57 +0000
Message-ID: <322586.c2190955268@nixpkgs.nixlore.dev>
In-Reply-To: <322586@nixpkgs.nixlore.dev>
References: <322586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322586#issuecomment-2190955268
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error (and the code that generates it) specifically mention that the dependency is not available for python 3.12, so that's impossible for you to have the same error with python311Packages.
