From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 1.15.4 -> 1.15.5
Date: Sat, 03 Feb 2024 16:56:06 +0000
Message-ID: <285183.c1925394338@nixpkgs.nixlore.dev>
In-Reply-To: <285183@nixpkgs.nixlore.dev>
References: <285183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285183#issuecomment-1925394338
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For master, we also need to make sure we bump vault-bin.

For 23.11 we _only_ need to backport the vault-bin bump (**not** this PR), because `vault` is still on 1.14.x which is not vulnerable to this.
