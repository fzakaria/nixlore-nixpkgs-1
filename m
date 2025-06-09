From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_podman:_5.4.1_=E2=86=92_5.5.1?=
Date: Mon, 09 Jun 2025 15:54:15 +0000
Message-ID: <408599.c2956205658@nixpkgs.nixlore.dev>
In-Reply-To: <408599@nixpkgs.nixlore.dev>
References: <408599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408599#issuecomment-2956205658
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/containers/podman/releases/tag/v5.5.1 is out

Thanks for the heads up, I updated the PR. v5.5.1 includes the purego dependency update so we can drop the patch to fix the build on x86_64-darwin.
