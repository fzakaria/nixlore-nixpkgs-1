From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleeting-plugin-aws: init at 1.0.0
Date: Thu, 21 Nov 2024 21:26:44 +0000
Message-ID: <338276.rc1852929222@nixpkgs.nixlore.dev>
In-Reply-To: <338276.rc1737406078@nixpkgs.nixlore.dev>
References: <338276@nixpkgs.nixlore.dev> <338276.rc1737406078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338276#discussion_r1852929222
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleeting-plugin-aws/package.nix b/pkgs/by-name/fl/fleeting-plugin-aws/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  meta = {
> +    description = "This is a fleeting plugin for AWS.";
> +    homepage = "https://gitlab.com/gitlab-org/fleeting/plugins/aws";
> +    license = lib.licenses.mit;
> +    mainProgram = "fleeting-plugin-aws";
> +    platforms = lib.platforms.all;
> +    # TODO: Find maintainer(s).
> +    maintainers = with lib.maintainers; [ ];

I assure you that @r-ryantm is not *that* diligent :p Plus, unless it's a breaking change, you could just make an update PR every few releases
