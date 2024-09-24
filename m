From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.mautrix-meta: Update config to 0.4 format
Date: Tue, 24 Sep 2024 23:13:56 +0000
Message-ID: <343606.rc1774204943@nixpkgs.nixlore.dev>
In-Reply-To: <343606.rc1769668600@nixpkgs.nixlore.dev>
References: <343606@nixpkgs.nixlore.dev> <343606.rc1769668600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343606#discussion_r1774204943
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix

Ping on this. I would like to get something fixed here so that I can get back to mainline nixpkgs.

I think 3 is actually feasible. We can check for old property names with an assertion and warn. I think we can get full coverage by reading [the migration provided by upstream](https://github.com/mautrix/meta/blob/f5440b05aac125b4c95b1af85635a717cbc6dd0e/cmd/mautrix-meta/legacymigrate.go#L23).
