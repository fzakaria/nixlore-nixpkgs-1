From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: drop
Date: Mon, 20 Nov 2023 12:13:52 +0000
Message-ID: <264361.rc1399118639@nixpkgs.nixlore.dev>
In-Reply-To: <264361.rc1399048925@nixpkgs.nixlore.dev>
References: <264361@nixpkgs.nixlore.dev> <264361.rc1399048925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264361#discussion_r1399118639
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
> @@ -17,7 +17,7 @@ let
>  
>    rubyEnv = bundlerEnv rec {
>      name = "gitlab-env-${version}";
> -    ruby = ruby_3_0;

Did I upgrade it to 3.2 by mistake? Then, we should go back to 3.1, sorry for that.
