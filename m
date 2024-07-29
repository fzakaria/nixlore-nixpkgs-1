From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PySide6 rebuilds Qt WebEngine
Date: Mon, 29 Jul 2024 08:11:47 +0000
Message-ID: <330736.c2255285634@nixpkgs.nixlore.dev>
In-Reply-To: <330736@nixpkgs.nixlore.dev>
References: <330736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330736#issuecomment-2255285634
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Letting the two Pythons coexist in the same dependency tree _should_ be a core strength of Nix…

Python throws a monkey wrench into that idea because it necessitates a rather widely-scoped PYTHONPATH for anything to work and you can't mix python versions in a single PYTHONPATH. It gets populated by propagated deps automagically because the PYTHONPATH must also include all transitive deps.
