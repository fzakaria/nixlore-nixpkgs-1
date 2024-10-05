From: "Nabile-Rahmani" <Nabile-Rahmani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: archive.org tarball mirror
Date: Sat, 05 Oct 2024 17:01:41 +0000
Message-ID: <346694.c2395118368@nixpkgs.nixlore.dev>
In-Reply-To: <346694@nixpkgs.nixlore.dev>
References: <346694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346694#issuecomment-2395118368
X-GitHub-Login: Nabile-Rahmani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CI is already unhappy, because you can’t use `fetchTarball` in Nixpkgs: https://gist.github.com/GrahamcOfBorg/f6b26d35518685817e6920b9fb75a280.
> 
> You want `fetchzip` or `fetchurl` (I forget which one `fetchFromGitHub` uses, probably the former).

Thank you ! It's indeed `fetchzip`; `fetchurl` mismatches the hash for reasons.
