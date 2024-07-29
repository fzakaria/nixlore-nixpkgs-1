From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix path to smartctl
Date: Mon, 29 Jul 2024 12:53:28 +0000
Message-ID: <330359.r2204837746@nixpkgs.nixlore.dev>
In-Reply-To: <330359@nixpkgs.nixlore.dev>
References: <330359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330359#pullrequestreview-2204837746
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also makes the overriding code in the NixOS module redundant, we should consider removing it.

https://github.com/NixOS/nixpkgs/blob/a04917482c5538ab16ce6fccbedcba555ba6c2b3/nixos/modules/services/monitoring/prometheus/exporters/smartctl.nix#L8
