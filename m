From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dqlite: build fail with "conflicting types for 'float_t'; have 'double'"
Date: Mon, 07 Jul 2025 02:57:25 +0000
Message-ID: <422385.c3043335575@nixpkgs.nixlore.dev>
In-Reply-To: <422385@nixpkgs.nixlore.dev>
References: <422385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422385#issuecomment-3043335575
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm: Compiled fine with the backported patch.
