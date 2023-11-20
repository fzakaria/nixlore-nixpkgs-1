From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: drop
Date: Mon, 20 Nov 2023 11:18:09 +0000
Message-ID: <264361.rc1399048925@nixpkgs.nixlore.dev>
In-Reply-To: <264361.patch.2e7b72c52f89@nixpkgs.nixlore.dev>
References: <264361@nixpkgs.nixlore.dev> <264361.patch.2e7b72c52f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264361#discussion_r1399048925
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -17,7 +17,7 @@ let
>  
>    rubyEnv = bundlerEnv rec {
>      name = "gitlab-env-${version}";
> -    ruby = ruby_3_0;

But afaik, GitLab isn't officially compatible with 3.2?

- 3.2: https://gitlab.com/gitlab-org/gitlab-development-kit/-/issues/1731
- 3.1 (which works): https://gitlab.com/groups/gitlab-org/-/epics/10034
