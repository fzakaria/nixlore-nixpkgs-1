From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crossplane-cli: init at 1.14.3
Date: Wed, 29 Nov 2023 23:59:17 +0000
Message-ID: <265354.rc1410003675@nixpkgs.nixlore.dev>
In-Reply-To: <265354.rc1409938888@nixpkgs.nixlore.dev>
References: <265354@nixpkgs.nixlore.dev> <265354.rc1409938888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265354#discussion_r1410003675
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossplane-cli/package.nix b/pkgs/by-name/cr/crossplane-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.crossplane.io/";
> +    changelog = "https://github.com/crossplane/crossplane/releases/tag/v${version}";
> +    description = "Utility to make using Crossplane easier";
> +    mainProgram = "crossplane-cli";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [selfuryon];

Fixed
