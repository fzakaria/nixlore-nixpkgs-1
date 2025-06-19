From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] treewide: use pytest-cov-stub
Date: Thu, 19 Jun 2025 23:09:50 +0000
Message-ID: <417430.c2989339801@nixpkgs.nixlore.dev>
In-Reply-To: <417430@nixpkgs.nixlore.dev>
References: <417430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417430#issuecomment-2989339801
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only new failures compared to hydra are
* https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python312Packages.devpi-ldap.x86_64-linux
* https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.python313Packages.pyipv8.x86_64-linux

They fail for me on master, and have rebuilds queued on hydra at the time of writing
