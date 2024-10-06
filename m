From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ryujinx has been removed. Need to decide next steps.
Date: Sun, 06 Oct 2024 17:05:42 +0000
Message-ID: <345758.c2395510502@nixpkgs.nixlore.dev>
In-Reply-To: <345758@nixpkgs.nixlore.dev>
References: <345758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345758#issuecomment-2395510502
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have a git archive tarball [. . .]

I am speaking about this in general terms.
A better rewording would be "a backup/mirror/copy/etc. is no more reliable than the original Git repo".

(Although, if we would be more paranoid about this, the tarball generated from `fetchFromGitHub` discards at least the `.git` dir. But let's not dig this conversation even more.)

> No offense, but it hurts inside when someone in a position of power does not seem to grasp the basics, but I'm willing to believe I'm misunderstanding.

[I have no power here.](https://img-9gag-fun.9cache.com/photo/aBKvy6x_700bwp.webp)
At best I can complain about bad code (or good code), but ultimately I do not have the last word.

> 
> There is a reason Nix trusts these cryptographic hashes that it systematically puts them on all packages.

Most of what I have written is not restricted to Nixpkgs, at least in principle.
This is just about a script that expects an input - and that input disappeared.
What should we do?

I think it makes few to no sense to keep this piece eating cycles on Hydra.

> Lastly, handwaving away a respected systems programming language on the basis of a single mistake is disheartening when they work so hard to make people's lives easier.

No one throws away OpenSSH away because or [RegreSSHion](https://xeiaso.net/shitposts/no-way-to-prevent-this/CVE-2024-6387/).
On the other hand, [homeric battles were fought because of backwards compat being broken](https://github.com/pyca/cryptography/issues/5771)...
