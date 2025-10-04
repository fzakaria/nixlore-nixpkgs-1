From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nix-prefetch-scripts: add nix-prefetch-fossil
Date: Sat, 04 Oct 2025 12:12:19 +0000
Message-ID: <407091.r3301800857@nixpkgs.nixlore.dev>
In-Reply-To: <407091@nixpkgs.nixlore.dev>
References: <407091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407091#pullrequestreview-3301800857
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben Q: what did your research return on using `[ -t 2 ]; … >&2` for non-errors? Will this fail downstream with `set -eu pipefail` + `nix-prefetch-fossil … | jq …`?
