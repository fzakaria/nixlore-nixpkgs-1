From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-openvpn-exporter: remove
Date: Thu, 25 Jan 2024 13:31:51 +0000
Message-ID: <276177.c1910228719@nixpkgs.nixlore.dev>
In-Reply-To: <276177@nixpkgs.nixlore.dev>
References: <276177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276177#issuecomment-1910228719
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also needs to remove the test in [nixos/tests/prometheus-exporters.nix](https://github.com/NixOS/nixpkgs/blob/df3443b573518c0c2eda2af1609da02476f7a283/nixos/tests/prometheus-exporters.nix#L960-L983), I think?
