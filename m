From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-dt: init at 0.4.1
Date: Thu, 25 Jul 2024 22:05:55 +0000
Message-ID: <328979.rc1692195618@nixpkgs.nixlore.dev>
In-Reply-To: <328979.patch.78eb75ea5517@nixpkgs.nixlore.dev>
References: <328979@nixpkgs.nixlore.dev> <328979.patch.78eb75ea5517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328979#discussion_r1692195618
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix
> @@ -0,0 +1,47 @@
> [...]
> +    install -dm755 $out/helm-dt/bin
> +    mv $out/bin/dt $out/helm-dt/bin/dt
> +    rmdir $out/bin
> +    install -m644 -Dt $out/helm-dt plugin.yaml
> +  '';
> +
> +  meta = with lib; {
> +    description = "Helm Distribution plugin is is a set of utilities and Helm Plugin for making offline work with Helm Charts easier.";

https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes

```suggestion
    description = "Helm Distribution plugin is is a set of utilities and Helm Plugin for making offline work with Helm Charts easier";
```
