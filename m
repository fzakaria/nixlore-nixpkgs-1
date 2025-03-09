From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:46:49 +0000
Message-ID: <385145.rc1986341481@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986341481
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.md b/nixos/modules/services/web-apps/opencloud.md
> @@ -0,0 +1,110 @@
> [...]
> +Please note that current NixOS module for OpenCloud is configured to run in
> +`fullstack` mode, which starts all the services for OpenCloud in a single
> +instance, in so called supervised mode. This will start multiple OpenCloud
> +services and listen on multiple other ports.
> +
> +Current known services and their ports are as below:
> +
> +| Service            | Group   |  Port |

We need to manage this zoo of ports. How about we set a base port and then allocate 20 ports from that?
