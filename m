From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-azure-login: Link Puppeteer to Chromium
Date: Mon, 11 Dec 2023 01:51:02 +0000
Message-ID: <272592.rc1421873909@nixpkgs.nixlore.dev>
In-Reply-To: <272592.patch.44896b15cb8c@nixpkgs.nixlore.dev>
References: <272592@nixpkgs.nixlore.dev> <272592.patch.44896b15cb8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272592#discussion_r1421873909
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-azure-login/package.nix b/pkgs/by-name/aw/aws-azure-login/package.nix
> @@ -60,17 +62,40 @@ stdenv.mkDerivation rec {
> [...]
> +
>    meta = {
>      description = "Use Azure AD SSO to log into the AWS via CLI";
>      homepage = "https://github.com/aws-azure-login/aws-azure-login";
>      license = lib.licenses.mit;
>      mainProgram = "aws-azure-login";
> -    maintainers = with lib.maintainers; [ yurrriq ];
> +    maintainers = with lib.maintainers; [ l0b0 ];

Thanks for this!
