From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sun, 19 Oct 2025 05:14:00 +0000
Message-ID: <424464.c3419223857@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#issuecomment-3419223857
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you create another toplevel setting `services.navidrome.plugins` (or `services.navidrome.extraPlugins`) and encourage people to use that instead, you can probably use `pkgs.symlinkJoin` or `pkgs.linkFarm` to automatically do this merging
