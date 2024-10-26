From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-power: 1.2.1 -> 1.2.2
Date: Sat, 26 Oct 2024 10:43:54 +0000
Message-ID: <350954.rc1817772003@nixpkgs.nixlore.dev>
In-Reply-To: <350954.rc1815258462@nixpkgs.nixlore.dev>
References: <350954@nixpkgs.nixlore.dev> <350954.rc1815258462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350954#discussion_r1817772003
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/system76-power/Cargo.lock b/pkgs/by-name/sy/system76-power/Cargo.lock

A new release of sysfs-class probably needs to be published to crates.io, and then system76-power upstream needs to use that released version rather than a git dependency, and then Nixpkgs needs to be updated to that version of system76-power.
