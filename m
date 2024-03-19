From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: 7.0.10 -> 8.0.1
Date: Tue, 19 Mar 2024 13:03:31 +0000
Message-ID: <291134.c2007123642@nixpkgs.nixlore.dev>
In-Reply-To: <291134@nixpkgs.nixlore.dev>
References: <291134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291134#issuecomment-2007123642
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it doesn't appear as if aarch64-linux is supported by upstream
not sure how best to reflect this in the package here
i'm inclined to skip the `qa_cli` test for `aarch64-linux` and hope that if there is an issue with the actual app a Nix user reports the issue to nixpkgs
(i have an aarch64 VPS available, but nothing i can practically check the GUI on)
