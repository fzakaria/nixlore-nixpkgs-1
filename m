From: "ElleNajt" <ElleNajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dataframe_image init
Date: Sun, 09 Mar 2025 21:47:23 +0000
Message-ID: <388352.rc1986428259@nixpkgs.nixlore.dev>
In-Reply-To: <388352.rc1986403254@nixpkgs.nixlore.dev>
References: <388352@nixpkgs.nixlore.dev> <388352.rc1986403254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388352#discussion_r1986428259
X-GitHub-Login: ElleNajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataframe_image/default.nix b/pkgs/development/python-modules/dataframe_image/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    # makeWrapperArgs. However, this did not resolve the test failures.
> +    #
> +    # I've left in selenium/firefox dependencies I used as comments for
> +    # convenience.
> +
> +  ];
> +
> +  meta = with lib; {

 presumably I should also change the `with python3Packages`, or is `with lib` particularly bad?
 edit: nvm, I have discovered all the PR's discussing `with lib` in meta
