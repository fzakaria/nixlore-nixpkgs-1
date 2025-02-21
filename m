From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/radarr,lidarr,readarr,whisparr,prowlarr: add settings option
Date: Fri, 21 Feb 2025 22:51:52 +0000
Message-ID: <384052.c2675775929@nixpkgs.nixlore.dev>
In-Reply-To: <384052@nixpkgs.nixlore.dev>
References: <384052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384052#issuecomment-2675775929
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'd care mainly if there was a way to set the various client API keys declaratively in Prowlarr, but that's not really doable from what I understand (except maybe if I hacked it in with some custom SQLite invocations...).

As it is, it feels like a small inconsistency with Sonarr's module.
