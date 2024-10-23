From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatcoll-python3: upgrade from Python 3.9 to Python 3.12
Date: Wed, 23 Oct 2024 00:33:46 +0000
Message-ID: <350003.c2430564018@nixpkgs.nixlore.dev>
In-Reply-To: <350003@nixpkgs.nixlore.dev>
References: <350003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350003#issuecomment-2430564018
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not really sure this is safe to do. Upgrading the python interpreter used should be able to break user code. Since upstream says they support up to 3.10 and recommend that, it seems reasonable to upgrade to that point, but not necessarily beyond.

On the other hand, it looks like upstream just didn't push a release out. I'll let you and @emilazy tell me what you prefer.
