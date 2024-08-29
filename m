From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleeting-plugin-aws: init at 1.0.0
Date: Thu, 29 Aug 2024 23:01:35 +0000
Message-ID: <338276.rc1737406078@nixpkgs.nixlore.dev>
In-Reply-To: <338276.patch.d5edf6df6120@nixpkgs.nixlore.dev>
References: <338276@nixpkgs.nixlore.dev> <338276.patch.d5edf6df6120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338276#discussion_r1737406078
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

I probably won't be a reliable maintainer, so leaving out a maintainers list for now.

Would the [GitLab maintainers team](https://github.com/NixOS/nixpkgs/blob/71e91c409d1e654808b2621f28a327acfdad8dc2/maintainers/team-list.nix#L379-L388) be interested in this? (cc: @globin @krav @talyz @yayayayaka)

I'll probably be adding GitLab's [Nesting](https://gitlab.com/gitlab-org/fleeting/nesting) as well since this work is in preparation for a GitLab Runner fleet on AWS Mac metal instances with nested virtualization ([example](https://docs.gitlab.com/runner/executors/instance.html#two-jobs-per-instance-unlimited-uses-nested-virtualization-on-ec2-mac-instances)).

I can also create packages for the other Fleeting plugins (Google Cloud and Azure).
