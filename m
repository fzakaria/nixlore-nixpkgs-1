From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.msmart-ng: init at 2024.9.0, home-assistant-custom-components.midea_ac: init at 2024.9.2
Date: Sat, 14 Sep 2024 14:56:40 +0000
Message-ID: <328419.r2304579756@nixpkgs.nixlore.dev>
In-Reply-To: <328419@nixpkgs.nixlore.dev>
References: <328419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328419#pullrequestreview-2304579756
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm both the cli `msmart-ng` exposes and the Home Assistant component work on `x86_64-linux`.
Note: One may have to disable the default NixOS firewall temporarily [for the discovery to work](https://github.com/mill1000/midea-msmart/issues/129).

---

Result of `nixpkgs-review pr 328419` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- home-assistant-custom-components.midea_ac
- python311Packages.msmart-ng
- python311Packages.msmart-ng.dist
- python312Packages.msmart-ng
- python312Packages.msmart-ng.dist

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
