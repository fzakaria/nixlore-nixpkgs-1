From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add localNetworkGameTransfers.openFirewall option
Date: Fri, 23 Feb 2024 21:08:01 +0000
Message-ID: <285627.c1961990795@nixpkgs.nixlore.dev>
In-Reply-To: <285627@nixpkgs.nixlore.dev>
References: <285627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285627#issuecomment-1961990795
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Merged client discovery port option into a single `mkIf` as recommended [here](https://github.com/NixOS/nixpkgs/pull/285627#discussion_r1477121437).
- Renamed option from `localNetworkTransfers.openFirewall` to `localNetworkGameTransfers.openFirewall`.
- Rebased onto latest `master`.
