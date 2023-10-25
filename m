From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Wed, 25 Oct 2023 21:29:37 +0000
Message-ID: <262915.rc1372345385@nixpkgs.nixlore.dev>
In-Reply-To: <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.patch.f4aeeb9e81cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1372345385
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.md b/nixos/modules/services/monitoring/certspotter.md
> @@ -0,0 +1,74 @@
> [...]
> +`false` and remove all previously saved log state in
> +`/var/lib/certspotter/logs`. The downloaded logs aren't saved, so if you
> +add a new domain to the watchlist and want Cert Spotter to go through
> +the logs again, you will have to remove `/var/lib/certspotter/logs`
> +again.
> +
> +After catching up with the logs, Cert Spotter will start monitoring live
> +logs. As of the moment of writing this, it uses around **20 Mbps** of

Nit: s/As of the moment of writing this/As of October 2023/
