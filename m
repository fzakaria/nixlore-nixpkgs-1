From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sat, 10 Feb 2024 16:47:49 +0000
Message-ID: <287565.rc1485196899@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1485196899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pingvin-share.md b/nixos/modules/services/web-apps/pingvin-share.md
> @@ -0,0 +1,86 @@
> [...]
> +A self-hosted file sharing platform and an alternative for WeTransfer.
> +
> +## Configuration {#module-services-pingvin-share-basic-usage}
> +
> +By default, the module will execute Pingvin Share backend and frontend on the ports 8080 and 3000.
> +
> +I will run two systemd services named `pingvin-share-backend` and `pingvin-share-frontend` in the data directory `/var/lib/pingvin-share`.
> +

This line contains very specific details about the service. The /var/lib directory is standard on NixOS for data and if changes are done to the service in the future, this could be easily missed.
