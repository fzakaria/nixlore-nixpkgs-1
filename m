From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Mon, 12 Aug 2024 20:27:41 +0000
Message-ID: <332183.rc1714330280@nixpkgs.nixlore.dev>
In-Reply-To: <332183.patch.81c0783c0e71@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev> <332183.patch.81c0783c0e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#discussion_r1714330280
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/containerd-config.nix b/nixos/tests/k3s/containerd-config.nix
> @@ -0,0 +1,54 @@
> +# A test that containerdConfigTemplate settings get written to containerd/config.toml
> +import ../make-test-python.nix (
> +  { lib, k3s, ... }:
> +  let
> +    nodeName = "test";
> +    shutdownGracePeriod = "1m13s";
> +    shutdownGracePeriodCriticalPods = "13s";

```suggestion
```
