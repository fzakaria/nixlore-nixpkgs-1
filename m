From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 11 Dec 2023 13:43:33 +0000
Message-ID: <272380.rc1422486565@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1775164495@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1775164495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1422486565
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/compress-deps-json.py b/pkgs/build-support/gradle/compress-deps-json.py
> @@ -0,0 +1,94 @@
> +import json

Any particular reason why this is not implemented in Nix? I Skimming over it, it looks like it could. Or maybe [`jq`](https://github.com/jqlang/jq#jq)? Probably this should not block this PR, I'm still curious, and could also re-implement it for you.
