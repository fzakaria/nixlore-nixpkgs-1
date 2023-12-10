From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fix unexpected nixpkgs data scheme breakage
Date: Sun, 10 Dec 2023 17:42:13 +0000
Message-ID: <272199.c1849031177@nixpkgs.nixlore.dev>
In-Reply-To: <272199@nixpkgs.nixlore.dev>
References: <272199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272199#issuecomment-1849031177
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why nixpkgs explicitly refers to the GDPR (https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L52) if there is strong aversion within the maintainers against actually following it.

FWIW, this was added for a **very** different reason than what you're arguing here: https://github.com/NixOS/nixpkgs/commit/f13283c3f545a351661fe9e35ede1ca677fea06b
