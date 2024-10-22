From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use the same config file name for cargo-setup-hook and fetch-cargo-tarball
Date: Tue, 22 Oct 2024 10:15:52 +0000
Message-ID: <350446.r2384727198@nixpkgs.nixlore.dev>
In-Reply-To: <350446@nixpkgs.nixlore.dev>
References: <350446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350446#pullrequestreview-2384727198
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is going to break FODs.  See previous attempts: https://github.com/NixOS/nixpkgs/pull/321095 (reverted in https://github.com/NixOS/nixpkgs/pull/321998), https://github.com/NixOS/nixpkgs/pull/339281.
