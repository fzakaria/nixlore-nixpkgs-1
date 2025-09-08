From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 14:08:50 +0000
Message-ID: <406847.rc2330377225@nixpkgs.nixlore.dev>
In-Reply-To: <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.patch.84d7ec6875a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330377225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.md b/nixos/modules/services/web-apps/ente.md
> @@ -0,0 +1,181 @@
> [...]
> +
> +[Ente](https://ente.io/) is a service that provides a fully open source,
> +end-to-end encrypted platform for photos and videos.
> +
> +## Quickstart {#module-services-ente-quickstart}
> +
> +To host ente, you need the following things:
> +- S3 storage server (either external or self-hosted via minio)

Maybe we can link minio from the nixos doc here?
