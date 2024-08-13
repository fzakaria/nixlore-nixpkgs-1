From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdrant-web-ui: 0.1.29 -> 0.1.30
Date: Tue, 13 Aug 2024 05:18:01 +0000
Message-ID: <334295.r2234518995@nixpkgs.nixlore.dev>
In-Reply-To: <334295@nixpkgs.nixlore.dev>
References: <334295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334295#pullrequestreview-2234518995
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Checked on `x86_64-linux`.

For the reference, how to run/test:
1. Either:
    1. Enable `qdrant` in NixOS config: `services.qdrant.enable = true;`.
    2. Or build and run `qdrant` + `qdrant-web-ui` with Nix:
       ```
       nix-build -A qdrant-web-ui -A qdrant https://github.com/r-ryantm/nixpkgs/archive/a852862f536fa49f46fff48081d5ad8feb0b7ef0.tar.gz
       QDRANT__SERVICE__STATIC_CONTENT_DIR=$PWD/result ./result-2/bin/qdrant
       ```
2. Access the dashboard at http://127.0.0.1:6333/dashboard.

Reviewed-by: xzfc <xzfc@users.noreply.github.com>
