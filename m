From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Sun, 16 Jun 2024 02:05:02 +0000
Message-ID: <319818.rc1641594299@nixpkgs.nixlore.dev>
In-Reply-To: <319818.patch.f7d0c482a2e2@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.patch.f7d0c482a2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1641594299
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix

`$out/bin` also contains 2 more executables, `install-clever-completion` and `uninstall-clever-completion`.
They appear to be bash scripts which were accidentally wrapped with nodejs, and don't work.
