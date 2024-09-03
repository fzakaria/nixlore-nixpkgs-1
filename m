From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saml2aws: install shell completion
Date: Tue, 03 Sep 2024 14:11:36 +0000
Message-ID: <339219.rc1742140504@nixpkgs.nixlore.dev>
In-Reply-To: <339219.rc1741985076@nixpkgs.nixlore.dev>
References: <339219@nixpkgs.nixlore.dev> <339219.rc1741985076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339219#discussion_r1742140504
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
> @@ -13,19 +20,29 @@ buildGoModule rec {
> [...]
> +    "cmd/saml2aws"
> +  ];
>  
>    ldflags = [
>      "-X main.Version=${version}"
>    ];
>  
> +  postInstall = ''

Thanks. I didn't know about this issue.
