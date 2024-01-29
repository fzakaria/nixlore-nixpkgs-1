From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/aria2: implement 'rpcSecretFile'
Date: Mon, 29 Jan 2024 16:08:23 +0000
Message-ID: <276306.c1915030730@nixpkgs.nixlore.dev>
In-Reply-To: <276306@nixpkgs.nixlore.dev>
References: <276306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276306#issuecomment-1915030730
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jys1670 this is why this was documented as a breaking change.

IMO, the user should opt in to unsecure setups, therefore having to `writeText` themselves seems fine to me.
