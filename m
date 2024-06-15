From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finamp: init at 0.9.8-beta
Date: Sat, 15 Jun 2024 20:28:08 +0000
Message-ID: <315139.c2170638486@nixpkgs.nixlore.dev>
In-Reply-To: <315139@nixpkgs.nixlore.dev>
References: <315139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315139#issuecomment-2170638486
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This depends on the `xdg-user-dir` tool, which I found out because my system configuration does not include this by default. Please add `xdg-user-dirs`(note the extra s on the end) to `buildInputs` so that the package runs properly if this is not installed seperately!

I've confirmed this fix works by getting a nix shell with this tool, and it works properly.
