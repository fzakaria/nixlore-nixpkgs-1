From: "chr4" <chr4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pgvecto-rs_0.3.0_=E2=86=92_0.4.0?=
Date: Wed, 09 Jul 2025 21:36:36 +0000
Message-ID: <381551.c3054149961@nixpkgs.nixlore.dev>
In-Reply-To: <381551@nixpkgs.nixlore.dev>
References: <381551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381551#issuecomment-3054149961
X-GitHub-Login: chr4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version [v1.133.0](https://github.com/immich-app/immich/releases/tag/v1.133.0) it seems that `pgvecto` is deprecated in favor of `vchord`. I believe this is the right way forward fixing this?

The official Docker images use `vchord` and the mentioned release notes provide the upgrade path, but when not using Docker there seems to be some effort involved within nixpkgs to migrate.

I couldn't find an issue/ merge request for this so far.
