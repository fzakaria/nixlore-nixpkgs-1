From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Colcon
Date: Sat, 05 Apr 2025 18:58:54 +0000
Message-ID: <396406.r2744965413@nixpkgs.nixlore.dev>
In-Reply-To: <396406@nixpkgs.nixlore.dev>
References: <396406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396406#pullrequestreview-2744965413
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

[This file](https://github.com/colcon/colcon-core/blob/f1d3055b2c39abb7b6e272c1cafbaf95780fd9a7/debian/patches/setup.cfg.patch#L13) contains a list of testing dependencies that are optional.

If a check prevents you from removing these dependencies, then try to use `pythonRemoveDeps`.
