From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chawan: `mancha -k` doesn't find results
Date: Sat, 05 Oct 2024 21:50:34 +0000
Message-ID: <346082.c2395206611@nixpkgs.nixlore.dev>
In-Reply-To: <346082@nixpkgs.nixlore.dev>
References: <346082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346082#issuecomment-2395206611
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why this is needed.

It's not directly mancha's fault, it's due to [a patch added in nixpkgs](https://github.com/NixOS/nixpkgs/blob/2a99ef97fb7d4c855757d711c1451630b2aa23cf/pkgs/by-name/ch/chawan/mancha-augment-path.diff) which uses the `-m` flag to allow the nixpkgs build of `mancha` to find its own manpages, so `MANCHA_MAN` was also set to point to `mandoc`
