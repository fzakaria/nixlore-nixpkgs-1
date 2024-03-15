From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwok/kwokctl: init at
Date: Fri, 15 Mar 2024 16:38:05 +0000
Message-ID: <296188.rc1526550306@nixpkgs.nixlore.dev>
In-Reply-To: <296188.r1939444466@nixpkgs.nixlore.dev>
References: <296188@nixpkgs.nixlore.dev> <296188.r1939444466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296188#discussion_r1526550306
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kwok/default.nix b/pkgs/development/tools/kwok/default.nix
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
