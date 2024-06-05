From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Wed, 05 Jun 2024 13:23:13 +0000
Message-ID: <314395.rc1627778502@nixpkgs.nixlore.dev>
In-Reply-To: <314395.rc1627588827@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev> <314395.rc1627588827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#discussion_r1627778502
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md b/pkgs/applications/networking/cluster/k3s/docs/CLUSTER_UPKEEP.md
> @@ -0,0 +1,86 @@
> [...]
> +
> +### Changing K3s Token
> +
> +Changing the K3s token requires resetting cluster. To reset the cluster, you must do the following:
> +
> +#### Stopping K3s
> +
> +Disabling K3s NixOS module won't stop K3s related dependencies, such as containerd or networking. For stopping everything, either run "k3s-killall.sh" script or reboot host.

Its available on default path, added a note to that effect to make it explicit. There are no arguments for the script and is just run directly.
