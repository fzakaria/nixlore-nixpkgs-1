From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mamelon: init at 3.3.5
Date: Thu, 31 Oct 2024 09:25:03 +0000
Message-ID: <343995.rc1824137287@nixpkgs.nixlore.dev>
In-Reply-To: <343995.patch.384ac2782e03@nixpkgs.nixlore.dev>
References: <343995@nixpkgs.nixlore.dev> <343995.patch.384ac2782e03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343995#discussion_r1824137287
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/mamelon/default.nix b/pkgs/data/fonts/mamelon/default.nix

Also this non-standard directory is not allowed for new single package. See `pkgs/by-name`
