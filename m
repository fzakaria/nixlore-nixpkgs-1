From: "tobifroe" <tobifroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klog-rs: init at 0.0.3
Date: Wed, 09 Oct 2024 06:21:21 +0000
Message-ID: <345863.rc1792907644@nixpkgs.nixlore.dev>
In-Reply-To: <345863.rc1792341718@nixpkgs.nixlore.dev>
References: <345863@nixpkgs.nixlore.dev> <345863.rc1792341718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345863#discussion_r1792907644
X-GitHub-Login: tobifroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/klog-rs/package.nix b/pkgs/by-name/kl/klog-rs/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  cargoHash = "sha256-mOFzlq5AEks9vwjk2FxTGLyw6RkI44kml2t8r1UsdOk=";
> +  checkFlags = [
> +    # this integration test depents on a running kubernetes cluster
> +    "--skip=k8s::tests::test_get_pod_list"
> +  ];
> +
> +  meta = {
> +    description = "klog is a tool that allows you to tail logs of multiple Kubernetes pods simultaneously.";

Adapted the description, thank you!
