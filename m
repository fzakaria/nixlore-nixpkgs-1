From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Sat, 30 Mar 2024 16:47:36 +0000
Message-ID: <294347.c2028262705@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2028262705
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke eval for packages where `src` can fail to eval, which is pretty much every package with binary-only sources.

shouldn't a binary-only package like that just lack the `src` attribute altogether? or it would just point to a binary tarball?

the code should check if `src` exists before trying to access it.

also, a specific example would be appreciated so i can replicate the issue.
