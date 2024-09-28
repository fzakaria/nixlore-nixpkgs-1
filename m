From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xen: nuke, move to by-name.
Date: Sat, 28 Sep 2024 23:08:44 +0000
Message-ID: <345192.rc1779814957@nixpkgs.nixlore.dev>
In-Reply-To: <345192.rc1779814726@nixpkgs.nixlore.dev>
References: <345192@nixpkgs.nixlore.dev> <345192.rc1779814726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345192#discussion_r1779814957
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/default.nix b/pkgs/by-name/xe/xen/default.nix

Naturally it still doesn't evaluate because the issue is in the generic builder, but at least it might pass one of the failing `vet` checks.
