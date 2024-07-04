From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/patroni: remove raft
Date: Thu, 04 Jul 2024 03:04:15 +0000
Message-ID: <324450.rc1665033768@nixpkgs.nixlore.dev>
In-Reply-To: <324450.patch.bca32a4163da@nixpkgs.nixlore.dev>
References: <324450@nixpkgs.nixlore.dev> <324450.patch.bca32a4163da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324450#discussion_r1665033768
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix

That `Folder where Patroni data will be written, used by Raft as well if enabled` might as well be removed.
