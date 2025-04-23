From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] protonvpn-gui: 4.9.5 -> 4.9.6
Date: Wed, 23 Apr 2025 15:28:47 +0000
Message-ID: <400949.c2824695368@nixpkgs.nixlore.dev>
In-Reply-To: <400949@nixpkgs.nixlore.dev>
References: <400949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400949#issuecomment-2824695368
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A _working_ fix is `(proton-vpn-local-agent.override { python3 = python; })`, but tbh `proton-vpn-local-agent` should be moved to `pkgs/development/python-modules/`
