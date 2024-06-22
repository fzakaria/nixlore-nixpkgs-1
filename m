From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tor,mullvad}-browser: 13.0.16 -> 13.5
Date: Sat, 22 Jun 2024 20:24:08 +0000
Message-ID: <321087.r2133926796@nixpkgs.nixlore.dev>
In-Reply-To: <321087@nixpkgs.nixlore.dev>
References: <321087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321087#pullrequestreview-2133926796
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 321087 --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- mullvad-browser
- tor-browser

Tested normal browsing, video and audio playback worked in both browsers.

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
