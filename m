From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Sat, 23 Nov 2024 11:20:20 +0000
Message-ID: <357444.rc1855174917@nixpkgs.nixlore.dev>
In-Reply-To: <357444@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#discussion_r1855174917
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kcp/default.nix b/pkgs/applications/networking/cluster/kcp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ldflags = [
> +    "-X k8s.io/client-go/pkg/version.gitCommit=${rev}"
> +    "-X k8s.io/client-go/pkg/version.gitTreeState=clean"
> +    "-X k8s.io/client-go/pkg/version.gitVersion=v${version}"
> +    # "-X k8s.io/client-go/pkg/version.gitMajor=${KUBE_MAJOR_VERSION}"
> +    # "-X k8s.io/client-go/pkg/version.gitMinor=${KUBE_MINOR_VERSION}"
> +    "-X k8s.io/client-go/pkg/version.buildDate=unknown"
> +    "-X k8s.io/component-base/version.gitCommit=${rev}"

No need to, just mark unkown
