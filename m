From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-dt: init at 0.4.1
Date: Thu, 25 Jul 2024 22:09:27 +0000
Message-ID: <328979.rc1692199135@nixpkgs.nixlore.dev>
In-Reply-To: <328979.patch.78eb75ea5517@nixpkgs.nixlore.dev>
References: <328979@nixpkgs.nixlore.dev> <328979.patch.78eb75ea5517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328979#discussion_r1692199135
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "helm-dt";
> +  version = "0.4.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "vmware-labs";
> +    repo = "distribution-tooling-for-helm";
> +    rev = "v${version}";
> +    sha256 = "sha256-KrQAlB0ORNzKIG2vxych3gVBytTh3Hhnjsyn1ia1ZQM=";

```suggestion
    hash = "sha256-KrQAlB0ORNzKIG2vxych3gVBytTh3Hhnjsyn1ia1ZQM=";
```
