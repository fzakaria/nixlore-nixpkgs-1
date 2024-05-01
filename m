From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm-mapkubeapis: init at 0.4.1
Date: Wed, 01 May 2024 21:57:47 +0000
Message-ID: <301933.rc1586869617@nixpkgs.nixlore.dev>
In-Reply-To: <301933.patch.b26ccee60e3c@nixpkgs.nixlore.dev>
References: <301933@nixpkgs.nixlore.dev> <301933.patch.b26ccee60e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301933#discussion_r1586869617
X-GitHub-Login: SuperSandro2000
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

```suggestion
    description = "Helm plugin which maps deprecated or removed Kubernetes APIs in a release to supported APIs";
```
