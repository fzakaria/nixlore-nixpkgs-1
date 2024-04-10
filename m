From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Wed, 10 Apr 2024 05:51:50 +0000
Message-ID: <291913.c2046586711@nixpkgs.nixlore.dev>
In-Reply-To: <291913@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#issuecomment-2046586711
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/476b8c276e2ae4c98efd1d8d759029e170c5ca98 broke my config with a message that [`services.xserver.displayManager.sessionPackages`](https://search.nixos.org/options?channel=unstable&show=services.xserver.displayManager.sessionPackages&from=0&size=50&sort=relevance&type=packages&query=sessionPackages) does not exist.

Found this PR and updated to remove `xserver`.
