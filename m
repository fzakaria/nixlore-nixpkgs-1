From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: port catch-conflicts to importlib.metadata
Date: Thu, 26 Oct 2023 15:06:52 +0000
Message-ID: <262548.c1781316337@nixpkgs.nixlore.dev>
In-Reply-To: <262548@nixpkgs.nixlore.dev>
References: <262548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262548#issuecomment-1781316337
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to fix `python311Packages.pyocd`, which was broken in 1453a954d3cff88fa26c5cabb1dc08f68cb9a613. Was one heck of a mass-rebuild though.
