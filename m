From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: remove ProcSubset from serviceConfig
Date: Sun, 22 Oct 2023 12:26:58 +0000
Message-ID: <262678.rc1367896695@nixpkgs.nixlore.dev>
In-Reply-To: <262678.patch.bff068e51434@nixpkgs.nixlore.dev>
References: <262678@nixpkgs.nixlore.dev> <262678.patch.bff068e51434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262678#discussion_r1367896695
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/esphome.nix b/nixos/modules/services/home-automation/esphome.nix
> @@ -112,7 +112,6 @@ in
>          ProtectKernelModules = true;
>          ProtectKernelTunables = true;
>          ProtectProc = "invisible";
> -        ProcSubset = "pid";

Make it `ProcSubset = "all";` to show it was considered.
