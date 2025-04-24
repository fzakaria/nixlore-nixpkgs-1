From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add libcbor to enable building nitro-enclave machine type
Date: Thu, 24 Apr 2025 11:16:18 +0000
Message-ID: <400365.c2827242243@nixpkgs.nixlore.dev>
In-Reply-To: <400365@nixpkgs.nixlore.dev>
References: <400365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400365#issuecomment-2827242243
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the base of this PR to staging because qemu changes cause Hydra to rebuild all NixOS tests. It looks fine but I want to run the tests locally before I merge.
