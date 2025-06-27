From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bindfs: incompatibility with fuse3 results in many different packages crash with SIGBUS
Date: Fri, 27 Jun 2025 16:26:22 +0000
Message-ID: <420513.c3013635361@nixpkgs.nixlore.dev>
In-Reply-To: <420513@nixpkgs.nixlore.dev>
References: <420513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420513#issuecomment-3013635361
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An unrelated idea, but I wonder if this could be caused by a filesystem corruption. Try doing a `nix store verify --all` or `nix-store --verify --check-contents`
