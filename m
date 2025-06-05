From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Thu, 05 Jun 2025 21:41:41 +0000
Message-ID: <400194.rc2130517122@nixpkgs.nixlore.dev>
In-Reply-To: <400194.rc2129326752@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev> <400194.rc2129326752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#discussion_r2130517122
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.md b/nixos/modules/services/matrix/draupnir.md
> @@ -0,0 +1,64 @@
> [...]
> +The Draupnir Matrix user expects to be free of any rate limiting.
> +See [Synapse #6286](https://github.com/matrix-org/synapse/issues/6286)
> +for an example on how to achieve this.
> +
> +If you want Draupnir to be able to deactivate users, move room aliases, shut down rooms, etc.
> +you'll need to make the Draupnir user a Matrix server admin.
> +
> +Now invite the Draupnir user to the management room.

SGTM.
