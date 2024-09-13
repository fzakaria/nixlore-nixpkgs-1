From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pico-sdk: 1.5.1 -> 2.0.0
Date: Fri, 13 Sep 2024 16:55:13 +0000
Message-ID: <333345.r2303619148@nixpkgs.nixlore.dev>
In-Reply-To: <333345@nixpkgs.nixlore.dev>
References: <333345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333345#pullrequestreview-2303619148
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good and works well on `x86_64-linux` and `aarch64-darwin`. I was able to update my derivations to build Pico binaries by adding (the upgraded) `picotool` to `nativeBuildInputs`.

I will file a PR to upgrade picotool once this is merged.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
