From: "kusold" <kusold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmagent fails to build if the configuration contains environment variables
Date: Wed, 25 Jun 2025 14:39:21 +0000
Message-ID: <367447.c3005043955@nixpkgs.nixlore.dev>
In-Reply-To: <367447@nixpkgs.nixlore.dev>
References: <367447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367447#issuecomment-3005043955
X-GitHub-Login: kusold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also applies to `services.victoriametrics`: https://github.com/NixOS/nixpkgs/pull/353950

AlertManager has an option to disable the config check, and the same approach should work here: https://github.com/NixOS/nixpkgs/blob/c7ab75210cb8cb16ddd8f290755d9558edde7ee1/nixos/modules/services/monitoring/prometheus/alertmanager.nix#L11-L19
