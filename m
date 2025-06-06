From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gem5, m5ops: init at 24.1.0.1
Date: Fri, 06 Jun 2025 20:07:58 +0000
Message-ID: <375739.rc2132848915@nixpkgs.nixlore.dev>
In-Reply-To: <375739@nixpkgs.nixlore.dev>
References: <375739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375739#discussion_r2132848915
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gem5/m5ops.nix b/pkgs/by-name/ge/gem5/m5ops.nix

please move this to pkgs/by-name/m5/m5ops/package.nix and remove the entry from all-packages.nix.
