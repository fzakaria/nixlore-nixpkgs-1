From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xrootd: 5.6.6 -> 5.7.1
Date: Sun, 06 Oct 2024 23:45:52 +0000
Message-ID: <345954.rc1789305079@nixpkgs.nixlore.dev>
In-Reply-To: <345954@nixpkgs.nixlore.dev>
References: <345954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345954#discussion_r1789305079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -634,6 +634,8 @@
>  
>  - `iproute2` now has libbpf support.
>  
> +- `xrootd` version `5.7.1` no longer produces `bin/test-runner` for test execution. Therefore, the `enableTestRunner` argument are removed from the override interface, and so does the `xrootd.tests.test-runner` package test.

Was this something externally exposed? Sounds more like an internal option to me.
