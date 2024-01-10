From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubevirt: 1.1.0 -> 1.1.1
Date: Wed, 10 Jan 2024 13:28:35 +0000
Message-ID: <279964.rc1447386238@nixpkgs.nixlore.dev>
In-Reply-To: <279964.rc1446957684@nixpkgs.nixlore.dev>
References: <279964@nixpkgs.nixlore.dev> <279964.rc1446957684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279964#discussion_r1447386238
X-GitHub-Login: haslersn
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

It seems I don't have permission to apply this suggestion.
