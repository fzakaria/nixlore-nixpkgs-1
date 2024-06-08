From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `castxml` binary is broken as it does not correctly link libLLVM
Date: Sat, 08 Jun 2024 00:41:05 +0000
Message-ID: <318055.c2155727757@nixpkgs.nixlore.dev>
In-Reply-To: <318055@nixpkgs.nixlore.dev>
References: <318055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318055#issuecomment-2155727757
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adding `llvm` to the `buildInputs` works for me.

Good point, somehow thought this was already the case.

PR up.
