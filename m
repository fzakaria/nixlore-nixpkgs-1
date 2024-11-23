From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Sat, 23 Nov 2024 11:20:02 +0000
Message-ID: <357444.rc1855174877@nixpkgs.nixlore.dev>
In-Reply-To: <357444@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#discussion_r1855174877
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kcp/default.nix b/pkgs/applications/networking/cluster/kcp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "kubernetes-kcp";
> +  version = "0.26.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kcp-dev";
> +    repo = "kcp";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-ZEgDeILo2weSAZgBsfR2EQyzym/I/+3P99b47E5Tfrw=";

```suggestion
    hash = "sha256-ZEgDeILo2weSAZgBsfR2EQyzym/I/+3P99b47E5Tfrw=";
```
