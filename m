From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins.nvim-java: init at 2024-12-24
Date: Sun, 05 Jan 2025 13:29:51 +0000
Message-ID: <370865.r2530898428@nixpkgs.nixlore.dev>
In-Reply-To: <370865@nixpkgs.nixlore.dev>
References: <370865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370865#pullrequestreview-2530898428
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Infinite recursion happens inside nix, so we can't do anything about it (I tried adding `nvim-java` to `nativeCheckInputs`).

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
