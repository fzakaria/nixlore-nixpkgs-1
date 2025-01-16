From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-ktop: remove duplicate
Date: Thu, 16 Jan 2025 19:21:22 +0000
Message-ID: <374336.rc1919081019@nixpkgs.nixlore.dev>
In-Reply-To: <374336.rc1918907623@nixpkgs.nixlore.dev>
References: <374336@nixpkgs.nixlore.dev> <374336.rc1918907623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374336#discussion_r1919081019
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -643,6 +643,7 @@ mapAliases {
>    kramdown-rfc2629 = throw "'kramdown-rfc2629' has been renamed to/replaced by 'rubyPackages.kramdown-rfc2629'"; # Converted to throw 2024-10-17
>    krb5Full = krb5;
>    krita-beta = throw "'krita-beta' has been renamed to/replaced by 'krita'"; # Converted to throw 2024-10-17
> +  ktop = kubectl-ktop throw "'ktop' has been removed as duplicate to 'kubectl-ktop'";

Thanks, updated.
