From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-rs: fix darwin build
Date: Thu, 15 Feb 2024 07:14:24 +0000
Message-ID: <288804.r1881955064@nixpkgs.nixlore.dev>
In-Reply-To: <288804@nixpkgs.nixlore.dev>
References: <288804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288804#pullrequestreview-1881955064
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> ofborg build successed.

Oh all right.
`nix build github:ocfox/nixpkgs/speedtest-rs#speedtest-rs -L --refresh --system aarch64-darwin` still fails for me but if it works on ofborg, then I think that we should go on and merge.

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
