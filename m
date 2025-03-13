From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] zarf: 0.41.0 -> 0.50.0
Date: Thu, 13 Mar 2025 07:43:07 +0000
Message-ID: <388272.rc1992948956@nixpkgs.nixlore.dev>
In-Reply-To: <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev> <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272#discussion_r1992948956
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
> @@ -6,40 +6,69 @@
> [...]
> -    "k8s.io/component-base/version.gitVersion=v0.0.0+zarf${src.rev}"
> +    "github.com/zarf-dev/zarf/src/cmd.helmVersion=v3.17.1"
>      "-X"
> -    "k8s.io/component-base/version.gitCommit=${src.rev}"
> +    "k8s.io/component-base/version.gitCommit=46cec01b77565e9dd354e5965a0aa63e26b7bafe"
>      "-X"
> -    "k8s.io/component-base/version.buildDate=1970-01-01T00:00:00Z"
> +    "k8s.io/component-base/version.buildDate=${buildDate}"

The previous value was for reproducibe builds, I would suggest to keep it
