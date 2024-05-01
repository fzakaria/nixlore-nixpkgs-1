From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm-mapkubeapis: init at 0.4.1
Date: Wed, 01 May 2024 23:19:50 +0000
Message-ID: <301933.rc1586914954@nixpkgs.nixlore.dev>
In-Reply-To: <301933.rc1586869617@nixpkgs.nixlore.dev>
References: <301933@nixpkgs.nixlore.dev> <301933.rc1586869617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301933#discussion_r1586914954
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mv $out/bin $out/helm-mapkubeapis/
> +    install -m644 -Dt $out/helm-mapkubeapis/config/ config/Map.yaml
> +    install -m644 -Dt $out/helm-mapkubeapis plugin.yaml
> +  '';
> +
> +  meta = {
> +    description =
> +      "A Helm plugin which maps deprecated or removed Kubernetes APIs in a release to supported APIs";

I ran it through `nixpkgs-fmt` and this is what it spit out, but I presume that's not standard :-) I'll commit your suggestion. Thank you
