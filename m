From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: Fix build
Date: Thu, 30 Jan 2025 08:37:08 +0000
Message-ID: <377696.r2583243702@nixpkgs.nixlore.dev>
In-Reply-To: <377696@nixpkgs.nixlore.dev>
References: <377696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377696#pullrequestreview-2583243702
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes are good but freestanding-toolchain's checks fail when cross compiling (aka enableAll is broken)
