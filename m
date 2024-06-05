From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Wed, 05 Jun 2024 13:31:59 +0000
Message-ID: <314395.rc1627795361@nixpkgs.nixlore.dev>
In-Reply-To: <314395.rc1627606297@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev> <314395.rc1627606297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#discussion_r1627795361
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/docs/USAGE.md b/pkgs/applications/networking/cluster/k3s/docs/USAGE.md
> @@ -0,0 +1,58 @@
> [...]
> +    serverAddr = "https://<ip of first node>:6443";
> +  };
> +}
> +```
> +
> +For this to work you need to open the aforementioned API, etcd, and flannel ports in the firewall. Note that it is [recommended](https://etcd.io/docs/v3.3/faq/#why-an-odd-number-of-cluster-members) to use an odd number of nodes in such a cluster.
> +
> +Tip: You might run into issues with coredns not being reachable from agent nodes. Right now, we disable the NixOS firewall all together until we find a better solution.

Updated verbiage to keep the tip but make it more relevant to our current situation.
