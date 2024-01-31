From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implicit attribute defaults/overrides inside package definition
Date: Wed, 31 Jan 2024 20:22:42 +0000
Message-ID: <273534.c1919888722@nixpkgs.nixlore.dev>
In-Reply-To: <273534@nixpkgs.nixlore.dev>
References: <273534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273534#issuecomment-1919888722
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For instance, evaluating `gcc.__versions.something` requires that we evaluate `gcc`, as well as `something`, which has a real performance cost when applied at a scale that isn't tiny.

With [lazy attribute sets](https://github.com/NixOS/nix/pull/4154) this could be improved. I'd like to pick up that PR again, cases where it seems useful frequently appear.
