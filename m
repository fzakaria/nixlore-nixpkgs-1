From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbucket-cli: init at 1.0.0
Date: Mon, 23 Sep 2024 00:15:26 +0000
Message-ID: <343292.rc1770666446@nixpkgs.nixlore.dev>
In-Reply-To: <343292@nixpkgs.nixlore.dev>
References: <343292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343292#discussion_r1770666446
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bitbucket-cli/default.nix b/pkgs/applications/version-management/bitbucket-cli/default.nix

 Oh this should be `pkgs/by-name/bi/bitbucket-cli/package.nix`. It is not registered to top-level now.
