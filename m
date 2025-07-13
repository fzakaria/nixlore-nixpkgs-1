From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/{u,v,w,x,y,z}*: migrate to pyproject = true
Date: Sun, 13 Jul 2025 18:48:30 +0000
Message-ID: <424841.c3067238920@nixpkgs.nixlore.dev>
In-Reply-To: <424841@nixpkgs.nixlore.dev>
References: <424841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424841#issuecomment-3067238920
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I think the difference is so trivial and the treewide to convert between the two so easy that I can’t comprehend why anyone would pick the nit.

I think for somebody on the outside, not dealing with python much, this is not easy to tell. The docs only mention `pyproject = true` - they don't even say `format = ` is a *thing*. At least in the parts that I looked at. So I can see where it's coming from, for sure.
