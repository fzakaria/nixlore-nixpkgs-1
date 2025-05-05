From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.k3s: There is no way of uninstalling, breaking reproducibility
Date: Mon, 05 May 2025 14:59:54 +0000
Message-ID: <404216.c2851287487@nixpkgs.nixlore.dev>
In-Reply-To: <404216@nixpkgs.nixlore.dev>
References: <404216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404216#issuecomment-2851287487
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you are asking for is undesirable. K3s stateful data shouldn't be deleted. But you can delete it on demand. There are instructions for it here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md#cluster-reset
