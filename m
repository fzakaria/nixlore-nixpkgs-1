From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langchain*: fix automatic updates
Date: Sun, 16 Mar 2025 10:44:47 +0000
Message-ID: <390196.r2688610446@nixpkgs.nixlore.dev>
In-Reply-To: <390196@nixpkgs.nixlore.dev>
References: <390196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390196#pullrequestreview-2688610446
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok for me, but I think that `passthru.updateScript` is set to `nix-update-script {}` by default for all python packages.

Reviewed-by: GaetanLepage <GaetanLepage@users.noreply.github.com>
