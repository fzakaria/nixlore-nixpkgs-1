From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: fix typo and enable new system rules
Date: Thu, 16 Nov 2023 18:36:06 +0000
Message-ID: <261684.c1815019179@nixpkgs.nixlore.dev>
In-Reply-To: <261684@nixpkgs.nixlore.dev>
References: <261684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261684#issuecomment-1815019179
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/f9947192cb86c2cdef137998f4b743f5f0f1e8bb only fixes this if `cfg.rules` is non-empty.

Is that intentional?
