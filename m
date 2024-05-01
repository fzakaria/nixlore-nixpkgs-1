From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] root: 6.30.04 -> 6.30.06
Date: Wed, 01 May 2024 00:44:33 +0000
Message-ID: <308122.c2087779433@nixpkgs.nixlore.dev>
In-Reply-To: <308122@nixpkgs.nixlore.dev>
References: <308122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308122#issuecomment-2087779433
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Jonas. And welcome to Nix! The PR looks good to me. Couple suggestions:
1. The commit message for a version bump should read as `attribute-name: prev-version -> new-version` (in this case, `root: 6.30.04 -> 6.30.06`)
2. Smaller distinct commits are preferred
3. Don't hesitate to add yourself to `root.meta.maintainers` https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-maintainers
