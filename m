From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klog-rs: init at 0.0.3
Date: Sat, 26 Oct 2024 14:22:52 +0000
Message-ID: <345863.rc1817860193@nixpkgs.nixlore.dev>
In-Reply-To: <345863.patch.da26ed26f00f@nixpkgs.nixlore.dev>
References: <345863@nixpkgs.nixlore.dev> <345863.patch.da26ed26f00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345863#discussion_r1817860193
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klog-rs/package.nix b/pkgs/by-name/kl/klog-rs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  checkFlags = [
> +    # this integration test depents on a running kubernetes cluster
> +    "--skip=k8s::tests::test_get_pod_list"
> +  ];
> +
> +  meta = {
> +    description = "Tool to tail logs of multiple Kubernetes pods simultaneously";
> +    homepage = "https://github.com/tobifroe/klog";

Not a blocker :)

```suggestion
    homepage = "https://github.com/tobifroe/klog";
    changelog = "https://github.com/tobifroe/klog/releases/tag/${version}";
```
