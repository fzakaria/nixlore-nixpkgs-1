From: "Guno327" <Guno327@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiled-exchange-2: init at 0.9.4
Date: Wed, 05 Mar 2025 00:54:27 +0000
Message-ID: <378980.rc1980491863@nixpkgs.nixlore.dev>
In-Reply-To: <378980.rc1965883467@nixpkgs.nixlore.dev>
References: <378980@nixpkgs.nixlore.dev> <378980.rc1965883467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378980#discussion_r1980491863
X-GitHub-Login: Guno327
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exiled-exchange-2/package.nix b/pkgs/by-name/ex/exiled-exchange-2/package.nix

I added the update script, but there was some issues running with the regex (mainly a lack of matching it seems). They have never released a 'dev' or similar release before so I do not see it as an issue. I ran the update script and it successfully updated to v0.8.0.
