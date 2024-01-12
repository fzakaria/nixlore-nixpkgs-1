From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mountpoint-s3: init at 1.3.2
Date: Fri, 12 Jan 2024 07:39:46 +0000
Message-ID: <280289.rc1449979703@nixpkgs.nixlore.dev>
In-Reply-To: <280289.rc1449147967@nixpkgs.nixlore.dev>
References: <280289@nixpkgs.nixlore.dev> <280289.rc1449147967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280289#discussion_r1449979703
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mountpoint-s3/package.nix b/pkgs/by-name/mo/mountpoint-s3/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "--skip=s3_crt_client::tests::test_expected_bucket_owner"
> +    "--skip=s3_crt_client::tests::test_user_agent_with_prefix"
> +    "--skip=s3_crt_client::tests::test_user_agent_without_prefix"
> +    "--skip=tests::smoke"
> +    # thread 'metrics::tests::basic_metrics' panicked at mountpoint-s3/src/metrics.rs:217:17:
> +    # assertion `left == right` failed
> +    #   left: 0
> +    #  right: 1

New release resolved this test failure!
