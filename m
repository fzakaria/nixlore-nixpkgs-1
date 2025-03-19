From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] below: 0.8.1 -> 0.9.0
Date: Wed, 19 Mar 2025 03:26:24 +0000
Message-ID: <390925.rc2002346908@nixpkgs.nixlore.dev>
In-Reply-To: <390925.rc2001737853@nixpkgs.nixlore.dev>
References: <390925@nixpkgs.nixlore.dev> <390925.rc2001737853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390925#discussion_r2002346908
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/below/update-Cargo.lock.patch b/pkgs/by-name/be/below/update-Cargo.lock.patch

There's already an [open issue](https://github.com/facebookincubator/below/issues/8245). Should we wait for that instead? This update fixes a security vulnerability (LPE).
