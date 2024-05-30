From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goread: init at 1.6.5
Date: Thu, 30 May 2024 14:18:14 +0000
Message-ID: <315903.rc1620817891@nixpkgs.nixlore.dev>
In-Reply-To: <315903.patch.81822fa98364@nixpkgs.nixlore.dev>
References: <315903@nixpkgs.nixlore.dev> <315903.patch.81822fa98364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315903#discussion_r1620817891
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13164,6 +13164,11 @@
>      githubId = 1788114;
>      name = "Meghea Iulian";
>    };
> +  meir = {

1. Add a reachable e-mail;
2. Split this into a separate commit (no need for a new PR).
