From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] awf: 1.4.0 -> 3.0.0
Date: Tue, 17 Jun 2025 21:08:54 +0000
Message-ID: <417475.c2981839583@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475#issuecomment-2981839583
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit weird. I would not do it the way you are. 

1. You are redirecting a package to a fork of the package.
2. You are the maintainer of said fork

w.r.t the second point, that is a conflict of interest. 

is awf broken? If not, then I would not touch it. If it is broken, I would either remove it, or add a patch to fix it if that is all that is needed.

I would then open a PR to add `awf-extended` as a new package to nixpkgs.
