From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Mon, 12 Aug 2024 21:53:27 +0000
Message-ID: <332183.rc1714407724@nixpkgs.nixlore.dev>
In-Reply-To: <332183.rc1714330280@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev> <332183.rc1714330280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#discussion_r1714407724
X-GitHub-Login: thomasjm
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

Done
