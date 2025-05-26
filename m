From: "axwnet" <axwnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Mon, 26 May 2025 13:07:10 +0000
Message-ID: <404891.rc2107324757@nixpkgs.nixlore.dev>
In-Reply-To: <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2107324757
X-GitHub-Login: axwnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.md b/nixos/modules/services/web-apps/opencloud.md
> @@ -0,0 +1,64 @@
> [...]
> +- allow NixOS to provision a default `opencloud.yaml` for you, containing default credentials
> +  for communication between the microservices
> +- provide additional secrets via `environmentFile`, provisioned out of band
> +
> +Please note that current NixOS module for OpenCloud is configured to run in
> +`fullstack` mode, which starts all the services for OpenCloud in a single
> +instance, in so called supervised mode. This will start multiple OpenCloud
> +services and listen on multiple other ports.

Yup I just saw this, and deleted the comment. Where can this documentation be found other than here?
