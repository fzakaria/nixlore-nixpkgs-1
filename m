From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse-unwrapped: 1.108.0 -> 1.109.0
Date: Tue, 25 Jun 2024 15:39:27 +0000
Message-ID: <320824.c2189293149@nixpkgs.nixlore.dev>
In-Reply-To: <320824@nixpkgs.nixlore.dev>
References: <320824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320824#issuecomment-2189293149
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for us this update broke nheko, schildichat, fluffychat, element-web (partially), and synapse itself (partially).

* `schildichat` no longer exist in nixpkgs.
* `nheko`, `fluffychat`, `element-web`, `synapse` are building in master.

`nixpkgs-review` didn't report breakage.

Are tests missing?

Can you clarify?
