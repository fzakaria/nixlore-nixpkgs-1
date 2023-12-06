From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.0.1 -> 2.1.1
Date: Wed, 06 Dec 2023 22:53:22 +0000
Message-ID: <272563.rc1418070206@nixpkgs.nixlore.dev>
In-Reply-To: <272563.rc1418069096@nixpkgs.nixlore.dev>
References: <272563@nixpkgs.nixlore.dev> <272563.rc1418069096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272563#discussion_r1418070206
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -19,13 +19,13 @@
> [...]
> +  version = "2.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "paperless-ngx";
>      repo = "paperless-ngx";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-qSX+r99y7a/eITfaC/UYqSgcxx/xYOqJ4tY/iuvoeNA=";
> +    rev = "v2.1.0";

thanks for catching that!
