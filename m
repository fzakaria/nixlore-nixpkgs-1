From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sat, 11 Apr 2026 14:52:20 +0000
Message-ID: <424464.rc3068174331@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3068174331
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/plugin-builder.nix b/pkgs/by-name/na/navidrome/plugins/plugin-builder.nix

If your builder exposes e.g. `passthru.isNavidromePlugin = true`, then `services.navidrome.plugins` can have a neat type check.
