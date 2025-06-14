From: "HyperfocusSurfer" <HyperfocusSurfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale-infcloud: unstable-2022-04-18 -> 3.5.3
Date: Sat, 14 Jun 2025 16:58:37 +0000
Message-ID: <416675.rc2147026225@nixpkgs.nixlore.dev>
In-Reply-To: <416675.patch.91800eb1eee8@nixpkgs.nixlore.dev>
References: <416675@nixpkgs.nixlore.dev> <416675.patch.91800eb1eee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416675#discussion_r2147026225
X-GitHub-Login: HyperfocusSurfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

Also, does `radicale-infcloud` really need to be a pythonModule? I've left it here mostly for compatibility, but I think it'd be more consistent to do smth similar to `lutris{,-free}`
