From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.4.0 -> 1.4.1
Date: Thu, 27 Jun 2024 15:59:14 +0000
Message-ID: <316178.c2195092972@nixpkgs.nixlore.dev>
In-Reply-To: <316178@nixpkgs.nixlore.dev>
References: <316178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316178#issuecomment-2195092972
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick question: why would `nix build .#meson` build after `gh pr checkout 316178` while `nix build "github:nixos/nixpkgs/refs/pull/316178/merge#meson"` fails to build? Aren't they supposed to build the same thing?
