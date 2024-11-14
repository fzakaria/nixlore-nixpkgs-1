From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwok/kwokctl: init at
Date: Thu, 14 Nov 2024 17:37:15 +0000
Message-ID: <296188.rc1842642781@nixpkgs.nixlore.dev>
In-Reply-To: <296188.patch.3b3abeba5d97@nixpkgs.nixlore.dev>
References: <296188@nixpkgs.nixlore.dev> <296188.patch.3b3abeba5d97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296188#discussion_r1842642781
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kwokctl/default.nix b/pkgs/development/tools/kwokctl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    installShellCompletion --cmd kwokctl \
> +      --bash <($out/bin/kwokctl completion bash) \
> +      --fish <($out/bin/kwokctl completion fish) \
> +      --zsh <($out/bin/kwokctl completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "Kubernetes WithOut Kubelet - Simulates thousands of Nodes and Clusters. ";

```suggestion
    description = "Kubernetes WithOut Kubelet - Simulates thousands of Nodes and Clusters";
```
