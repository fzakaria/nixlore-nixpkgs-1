From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Tue, 16 Jan 2024 17:38:45 +0000
Message-ID: <278750.c1894209258@nixpkgs.nixlore.dev>
In-Reply-To: <278750@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#issuecomment-1894209258
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the first check is not going through for some reason.. I don't really understand the issue here. The error `error: path '/home/runner/work/nixpkgs/nixpkgs/"pkgs/by-name/sc/scalpel/package.nix"' does not exist` stipulates that my `package.nix` file is not existing. Didn't do any changes except squashing the commits and editing two lines.
