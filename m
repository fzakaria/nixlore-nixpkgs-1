From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-timelogs: init at 0.3.0
Date: Mon, 26 Aug 2024 15:59:05 +0000
Message-ID: <337461.rc1731462127@nixpkgs.nixlore.dev>
In-Reply-To: <337461.rc1731401830@nixpkgs.nixlore.dev>
References: <337461@nixpkgs.nixlore.dev> <337461.rc1731401830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337461#discussion_r1731462127
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-timelogs/package.nix b/pkgs/by-name/gi/gitlab-timelogs/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      iconv
> +    ];
> +
> +  cargoHash = "sha256-REE7DWY0l4TTDTwWFWVr3Zk/oLQlOjrbFEWSFUlBEig=";
> +
> +  meta = {
> +    description = " CLI utility to support you with your time logs in GitLab";
> +    mainProgram = "ttfb";

yikes, copy & paste - thanks!
