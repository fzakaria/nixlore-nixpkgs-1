From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubevirt: 1.1.0 -> 1.1.1
Date: Wed, 10 Jan 2024 07:00:56 +0000
Message-ID: <279964.rc1446957684@nixpkgs.nixlore.dev>
In-Reply-To: <279964.patch.7a3cc8682f97@nixpkgs.nixlore.dev>
References: <279964@nixpkgs.nixlore.dev> <279964.patch.7a3cc8682f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279964#discussion_r1446957684
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/kubevirt/default.nix b/pkgs/tools/virtualization/kubevirt/default.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "1.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "kubevirt";
>      repo = "kubevirt";
>      rev = "v${version}";
> -    sha256 = "sha256-dW2rHW/37Jpk3vuu3O87nynK8Mp0IAqpkRvBDxT/++I=";
> +    sha256 = "sha256-4r85RDfndLUjpAmipe3oLFcGzD4GRfPgf7wku2unoes=";

```suggestion
    hash = "sha256-4r85RDfndLUjpAmipe3oLFcGzD4GRfPgf7wku2unoes=";
```
