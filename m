From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinchflat: use a static user
Date: Tue, 10 Jun 2025 10:55:46 +0000
Message-ID: <415304.c2958686010@nixpkgs.nixlore.dev>
In-Reply-To: <415304@nixpkgs.nixlore.dev>
References: <415304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415304#issuecomment-2958686010
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with `isSystemUser=true` nixos will pick ids below 1000, and persist them on the host in the event of you deactivating the service and reactivating it again. Fixed IDs via `nixos/modules/misc/ids.nix` only really become neccesary if the state directory has to be consistent across multiple hosts due to for example using NFS or storing uids and gids in a remote database. Is this the case?

Alright - thanks for the explanation. No, in that case it's probably not necessary.

Removed the fixed id.
