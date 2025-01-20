From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.jax: 0.4.38 -> 0.5.0
Date: Mon, 20 Jan 2025 14:48:59 +0000
Message-ID: <374810.c2602617020@nixpkgs.nixlore.dev>
In-Reply-To: <374810@nixpkgs.nixlore.dev>
References: <374810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374810#issuecomment-2602617020
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will retry. Isn't python313Packages.jax in the list of broken packages in your nixpkgs-review output for Darwin too? Do you have logs from the failure?

I am facing the same `nanobind` error when building `python313Packages.jax` on `aarch64-darwin`.
- `python313Packages.jax` builds fine on linux
- `python312Packages.jax` builds fine on all platforms.
