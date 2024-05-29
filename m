From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scorecard: 4.12.0 -> 4.13.1
Date: Wed, 29 May 2024 11:49:47 +0000
Message-ID: <315589.rc1618745949@nixpkgs.nixlore.dev>
In-Reply-To: <315589.patch.5b52f8bfda0c@nixpkgs.nixlore.dev>
References: <315589@nixpkgs.nixlore.dev> <315589.patch.5b52f8bfda0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315589#discussion_r1618745949
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/scorecard/default.nix b/pkgs/tools/security/scorecard/default.nix
> @@ -56,6 +56,9 @@ buildGoModule rec {
>      }
>      # Ensure other e2e tests that have escaped the e2e dir dont run
>      export SKIP_GINKGO=1
> +
> +    # TODO

Would `checkFlags` work in this case?

See pkgs/tools/admin/aws-sso-cli/default.nix for an example

Also if the comment could be updated that'd be great
