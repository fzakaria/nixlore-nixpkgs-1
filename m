From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatcoll-python3: upgrade from Python 3.9 to Python 3.12
Date: Wed, 23 Oct 2024 08:34:50 +0000
Message-ID: <350003.c2431308594@nixpkgs.nixlore.dev>
In-Reply-To: <350003@nixpkgs.nixlore.dev>
References: <350003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350003#issuecomment-2431308594
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hopefully upstream will tag a new release soon. If not, I think given that they’re clearly willing to do so with these patches but just haven’t gotten around to it yet speaks to it being okay for us to apply them; they are quite trivial in any case.

Any Python bump could potentially break user code but of course CPython 3.9 will not be in Nixpkgs forever and given that upstream specifically recommends using the latest Python it seems reasonable to follow that advice.
