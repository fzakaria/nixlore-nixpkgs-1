From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pgvecto-rs_0.3.0_=E2=86=92_0.4.0?=
Date: Wed, 12 Feb 2025 22:02:51 +0000
Message-ID: <381551.c2654939747@nixpkgs.nixlore.dev>
In-Reply-To: <381551@nixpkgs.nixlore.dev>
References: <381551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381551#issuecomment-2654939747
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@repomaa the only problem with Immich is that it can't upgrade from 0.3.0 to 0.4.0. If you are starting fresh there should be nothing preventing you from using pgvecto-rs 0.4.0 (I can't promise full compatibility or an upgrade path to tensorchord tho). You just have to patch Immich to get around the version check.
Let me know if you still want me to do the upgrade, it isn't much work since I've done it before, just need to re-use the PR.
