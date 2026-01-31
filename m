From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.5.7 -> 1.5.7-kernel
Date: Sat, 31 Jan 2026 16:44:13 +0000
Message-ID: <399543.c3828812310@nixpkgs.nixlore.dev>
In-Reply-To: <399543@nixpkgs.nixlore.dev>
References: <399543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399543#issuecomment-3828812310
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing: staging already has the correct latest version (1.5.7). This PR incorrectly targets `1.5.7-kernel`, which is a kernel-specific tag not intended for general use.
