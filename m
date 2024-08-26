From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-timelogs: init at 0.3.0
Date: Mon, 26 Aug 2024 20:46:20 +0000
Message-ID: <337461.rc1731806539@nixpkgs.nixlore.dev>
In-Reply-To: <337461.rc1731401830@nixpkgs.nixlore.dev>
References: <337461@nixpkgs.nixlore.dev> <337461.rc1731401830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337461#discussion_r1731806539
X-GitHub-Login: xanderio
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

fyi: There is no need of this as the binary name matches the derivation name.
