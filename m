From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opener: init at 0.1.5
Date: Wed, 11 Dec 2024 07:12:32 +0000
Message-ID: <364141.rc1879465844@nixpkgs.nixlore.dev>
In-Reply-To: <364141.patch.e443609d4543@nixpkgs.nixlore.dev>
References: <364141@nixpkgs.nixlore.dev> <364141.patch.e443609d4543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364141#discussion_r1879465844
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opener/package.nix b/pkgs/by-name/op/opener/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  vendorHash = "sha256-xwMRWEwrG12QevVVTMC9OTdjIBoxR1AHkoa6OErPpF4=";
> +
> +  meta = {
> +    description = "Open URL in your local web browser from the SSH-connected remote environment";
> +    homepage = "https://github.com/superbrothers/opener";
> +    changelog = "https://github.com/superbrothers/opener/releases/tag/v${version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.all ];

don't shift the burden onto all of us, just add yourself (or find someone who maintains it)
