From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.gcs-oauth2-boto-plugin: 3.0 -> 3.2
Date: Sun, 05 May 2024 21:25:20 +0000
Message-ID: <309225.c2094956203@nixpkgs.nixlore.dev>
In-Reply-To: <309225@nixpkgs.nixlore.dev>
References: <309225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309225#issuecomment-2094956203
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 309225` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- nixops_unstable_full
- nixops_unstable_full.dist
- patroni
- patroni.dist
- python311Packages.amazon-kclpy
- python311Packages.amazon-kclpy.dist
- python311Packages.heudiconv
- python311Packages.heudiconv.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist

  19 packages built:

- datalad
- datalad.dist
- google-cloud-sdk-gce
- google-compute-engine (python311Packages.google-compute-engine)
- google-compute-engine.dist (python311Packages.google-compute-engine.dist)
- kargo
- kargo.dist
- nixops_unstablePlugins.nixops-aws
- nixops_unstablePlugins.nixops-aws.dist
- python311Packages.boto
- python311Packages.boto.dist
- python311Packages.gcs-oauth2-boto-plugin
- python311Packages.gcs-oauth2-boto-plugin.dist
- python311Packages.qds-sdk
- python311Packages.qds-sdk.dist
- toil
- toil.dist
- wal_e
- wal_e.dist

i'm not sure if this PR is the result of the failures here, but in any case here are the logs
[logs.tar.gz](https://github.com/NixOS/nixpkgs/files/15214610/logs.tar.gz)
