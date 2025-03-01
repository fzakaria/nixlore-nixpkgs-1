From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bees: sync service configuration with upstream
Date: Sat, 01 Mar 2025 14:12:43 +0000
Message-ID: <348054.rc1976427293@nixpkgs.nixlore.dev>
In-Reply-To: <348054.patch.71204983bd21@nixpkgs.nixlore.dev>
References: <348054@nixpkgs.nixlore.dev> <348054.patch.71204983bd21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348054#discussion_r1976427293
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bees.nix b/nixos/modules/services/misc/bees.nix
> @@ -99,25 +98,10 @@ in
> [...]
> -            KillMode = "control-group";
> -            KillSignal = "SIGTERM";
> -            MemoryAccounting = true;
> -            Nice = 19;
> -            Restart = "on-abnormal";
> -            StartupCPUWeight = 25;
> -            StartupIOWeight = 25;
> -            SyslogIdentifier = "beesd"; # would otherwise be "bees-service-wrapper"

And this, unless it is already specified in the upstream file.
