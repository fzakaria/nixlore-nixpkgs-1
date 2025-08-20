From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.12.14 -> 1.0.4
Date: Wed, 20 Aug 2025 10:46:10 +0000
Message-ID: <425108.c3205542962@nixpkgs.nixlore.dev>
In-Reply-To: <425108@nixpkgs.nixlore.dev>
References: <425108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425108#issuecomment-3205542962
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this now using prebuilt binaries? In that case, can you update meta to reflect that? The attribute to set is called `sourceProvenance`, see https://ryantm.github.io/nixpkgs/stdenv/meta/#sec-meta-sourceProvenance
