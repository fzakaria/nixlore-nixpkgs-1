From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slint-viewer: init at 1.10.0
Date: Tue, 01 Apr 2025 06:32:02 +0000
Message-ID: <394944.c2768312214@nixpkgs.nixlore.dev>
In-Reply-To: <394944@nixpkgs.nixlore.dev>
References: <394944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394944#issuecomment-2768312214
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing with the cargo.lock is that when you pass that in, crates can get fetched from `cache.nixos.org`. Otherwise, it's creating a big folder of tarballs from `crates.io` manually and hogs disk space, as it does this for every rebuild.
