From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 00:55:30 +0000
Message-ID: <355785.rc1843059155@nixpkgs.nixlore.dev>
In-Reply-To: <355785.r2437468389@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.r2437468389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843059155
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/add-Cargo.lock.patch b/pkgs/by-name/po/porn-vault/add-Cargo.lock.patch

This should be the raw Cargo.lock file. It doesn't really have much purpose as a patch, and `Cargo.lock`s can be handled properly by things like `nix-update-script`
