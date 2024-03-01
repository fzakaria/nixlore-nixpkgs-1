From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Fri, 01 Mar 2024 10:57:25 +0000
Message-ID: <286522.c1972974171@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1972974171
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can, just for testing, change your nixpkgs input to point to `github:K900/nixpkgs/fcitx5-configtool-qt6`, then add `qt6Packages.fcitx5-configtool` to your `environment.systemPackages` and rebuild.
