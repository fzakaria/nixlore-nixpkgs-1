From: "mmarquez76" <mmarquez76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix k3s.service crash on multi-node clusters with suggested config
Date: Sun, 16 Mar 2025 02:08:47 +0000
Message-ID: <390275.rc1997460962@nixpkgs.nixlore.dev>
In-Reply-To: <390275.patch.f00badc853d1@nixpkgs.nixlore.dev>
References: <390275@nixpkgs.nixlore.dev> <390275.patch.f00badc853d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390275#discussion_r1997460962
X-GitHub-Login: mmarquez76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/docs/USAGE.md b/pkgs/applications/networking/cluster/k3s/docs/USAGE.md
> @@ -21,7 +21,6 @@
>  ```
>  
>  Once the above changes are active, you can access your cluster through `sudo k3s kubectl` (e.g. `sudo k3s kubectl cluster-info`) or by using the generated kubeconfig file in `/etc/rancher/k3s/k3s.yaml`.
> -Multi-node setup

This is just me also fixing a typo I saw in the file while I was here. Not relevant to the k3s functionality, just a formatting thing.
