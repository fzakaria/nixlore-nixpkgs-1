From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Wed, 20 Mar 2024 13:15:16 +0000
Message-ID: <264126.c2009542756@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2009542756
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * [6b05225](https://github.com/NixOS/nixpkgs/commit/6b05225e362d7e004f854949742944101fdf3821): The `src` tarball is _not_ the same as the Git repo, so I had to modify a patch slightly.

If the only modification was deleting the `.gitignore` changes, you can pass `excludes = [".gitignore"]` to `fetchpatch`. 

Thanks for the update, by the way! The changes here are looking good. I will probably review them in more detail on the weekend. I also just merged the Sage 10.3 upgrade, which included a Singular bump to 4.3.2p16.
