From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lean4: 4.10.0 -> 4.13.0
Date: Sat, 09 Nov 2024 03:30:34 +0000
Message-ID: <351485.r2425177742@nixpkgs.nixlore.dev>
In-Reply-To: <351485@nixpkgs.nixlore.dev>
References: <351485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351485#pullrequestreview-2425177742
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jthulhu, thanks very much for the pull request! However, I'd prefer Lean to be updated one version at a time, so that hopefully each version ends up in cache.nixos.org, for the sake of Lean projects that don't use the very latest version of Lean (as originally discussed [here](https://github.com/NixOS/nixpkgs/pull/331445#issuecomment-2335143842)).
I've created the following pull requests:
- https://github.com/NixOS/nixpkgs/pull/354669
- https://github.com/NixOS/nixpkgs/pull/354670 (draft)
- https://github.com/NixOS/nixpkgs/pull/354671 (draft)

I apologise for it currently being a bit behind the latest version, but updating one version at a time should be better in the long term for projects that may need `4.11` or `4.12`. Hopefully we can get all these merged fairly soon. :smiley: 

Also, thanks for indicating that `cadical` and `libuv` were needed :heart:
