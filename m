From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Fri, 09 Aug 2024 17:11:47 +0000
Message-ID: <331315.c2278386798@nixpkgs.nixlore.dev>
In-Reply-To: <331315@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315#issuecomment-2278386798
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding `setup.py` and `setup.cfg`, we could use `ast` and `configparser` to modify `install_requires` and `tests_require`.

A `ast` solution would likely assume the requirements are expressed as a literal, I think it is better to shim `setup` instead
