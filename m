From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleeting-plugin-aws: init at 1.0.0
Date: Thu, 21 Nov 2024 21:33:34 +0000
Message-ID: <338276.rc1852936172@nixpkgs.nixlore.dev>
In-Reply-To: <338276.rc1737406078@nixpkgs.nixlore.dev>
References: <338276@nixpkgs.nixlore.dev> <338276.rc1737406078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338276#discussion_r1852936172
X-GitHub-Login: commiterate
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

For context, most of the recent packages I've been adding or fixing are speculative work for Nix-based Linux + Darwin GitLab Runners on AWS.

I'm not actually sure whether the motivating project will become a full-time thing. If it does, I'm happy to put myself as a maintainer. If it doesn't, I probably won't be a suitable maintainer since I won't use the packages.

People who use the package regularly are probably the best candidates for a maintainer, but I don't plan on dumping unwanted maintenance work on others by auto-assigning existing maintainers to packages that seem relevant to them.
