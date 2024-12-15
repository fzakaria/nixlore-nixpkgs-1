From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.aiohttp-json-rpc: init at 0.13.3
Date: Sun, 15 Dec 2024 18:11:46 +0000
Message-ID: <295960.rc1885792750@nixpkgs.nixlore.dev>
In-Reply-To: <295960.patch.fc4305e00cff@nixpkgs.nixlore.dev>
References: <295960@nixpkgs.nixlore.dev> <295960.patch.fc4305e00cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295960#discussion_r1885792750
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-json-rpc/default.nix b/pkgs/development/python-modules/aiohttp-json-rpc/default.nix

You need to reference this in `pkgs/top-level/python-packages.nix`.
