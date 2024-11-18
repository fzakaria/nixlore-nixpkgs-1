From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Mon, 18 Nov 2024 13:49:26 +0000
Message-ID: <355785.rc1846622400@nixpkgs.nixlore.dev>
In-Reply-To: <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.patch.dbfde9db1c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1846622400
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/Cargo.lock b/pkgs/by-name/po/porn-vault/Cargo.lock

Can you use https://github.com/NixOS/nixpkgs/pull/349360 instead of committing the `Cargo.lock` file?

While adding `Cargo.lock` is fine, let's avoid adding even more bloat to `nixpkgs`.
