From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 01:43:04 +0000
Message-ID: <326406.r2173511661@nixpkgs.nixlore.dev>
In-Reply-To: <326406@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#pullrequestreview-2173511661
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i skipped some files but from what i can tell this downloads some tarballs and unpacks them then a bunch of derivations just copies files or creates symlinks from the unpacked tarballs.

so there are just some minor nits to align with the contribution guidelines like adding pre/post hooks if the Phase is overridden.

and then it seems that many of the derivations can just be using runCommandLocal as they are just copying files out of the unpacked SDK tarball.

I marked some but the comments are about the same on every derivation so i stopped.
