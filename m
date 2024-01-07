From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env upgrade replaces sqlite 3.43.2 with sqlite-20190813-git with missing sqlite3 binary
Date: Sun, 07 Jan 2024 00:28:12 +0000
Message-ID: <277571.c1879892844@nixpkgs.nixlore.dev>
In-Reply-To: <277571@nixpkgs.nixlore.dev>
References: <277571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277571#issuecomment-1879892844
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Uthar so should `lisp-` or maybe `pkg.pname` be prepended as before in the package template? I guess nobody has complained before because not too many people keep using `nix-env` (fortunately…).
