From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Sun, 31 Mar 2024 12:37:12 +0000
Message-ID: <298983.c2028701697@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2028701697
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure if there's cases where we have paths only available on the deployment target, or which contain secrets, so should not end up in the store.

This will always loop them through the store. I'd like to do a careful search before merging this.
