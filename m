From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: replace all pytest-cov patching outside of pythonPackages with pytest-cov-stub
Date: Thu, 29 Aug 2024 02:00:42 +0000
Message-ID: <336777.c2316571553@nixpkgs.nixlore.dev>
In-Reply-To: <336777@nixpkgs.nixlore.dev>
References: <336777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336777#issuecomment-2316571553
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i relaxed `appthreat-vulnerability-db` in dep-scan and confirmed that `--cov` is accepted by pytest

[context](https://hydra.nixos.org/build/269551805)
