From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Tue, 19 Mar 2024 19:49:00 +0000
Message-ID: <294347.c2007995396@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2007995396
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Chances are, that with the introduction of `repository`, the `homepage` field will lead to more end-user facing documentation, which is totally fine.
> 
> But if the repository URL is now auto-computed, that means there is no actual link in the package definition to follow, which is a downgrade for the development experience.

we could set a guideline that at least one of `homepage` or `repository` has to have an actual value withing the derivation expression.

> Note that this will be the third URL in `meta`: `homepage`, `downloadPage` and now `repository`. I wonder specifically about the redundancy between `downloadPage` and `repository`.

1. fourth, actually, `changelog` also exists.
2. `downloadPage` is described as "The page where a link to the current version can be found".  it's not clear if that refers to binaries, source tarballs, or both.  additionally, it is not widely used as far as i can tell.
