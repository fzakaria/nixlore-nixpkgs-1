From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: allow synapse to write to directories of unix socket paths
Date: Fri, 15 Mar 2024 18:52:41 +0000
Message-ID: <292473.c2000261843@nixpkgs.nixlore.dev>
In-Reply-To: <292473@nixpkgs.nixlore.dev>
References: <292473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292473#issuecomment-2000261843
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't bypass file system permissions, its just a bind mount (compared to ReadPaths not a read only bind mount)

Yep, that's what I wanted to point out.

I  think I was confused and somehow missed we had `ProtectSystem=strict`. Anyways, tested this in a more reasonable manner now and agree, the change makes sense as-is. Apologies!
