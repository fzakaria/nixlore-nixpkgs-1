From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: 2.4.0 -> 2.4.1
Date: Mon, 29 Jan 2024 06:52:54 +0000
Message-ID: <284591.c1914068556@nixpkgs.nixlore.dev>
In-Reply-To: <284591@nixpkgs.nixlore.dev>
References: <284591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284591#issuecomment-1914068556
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah apparently the check by @infinisil checks for new top-level call and not for new _files_ being called from the top-level, so the directory has to be moved to `pkgs/by-name/sb/sbcl` and all the calls to it retargeted. But hopefully this shouldn't break anything in the process…
