From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: remove xz dep
Date: Sun, 06 Apr 2025 17:17:05 +0000
Message-ID: <396273.c2781518892@nixpkgs.nixlore.dev>
In-Reply-To: <396273@nixpkgs.nixlore.dev>
References: <396273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396273#issuecomment-2781518892
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xz is used for self-update:  https://github.com/typst/typst/blob/48261df87334bef2c58c5f55b0b2988a4fd3f1fc/crates/typst-cli/src/update.rs?plain=1#L212

Therefore, it can safely be disabled in Nix.
