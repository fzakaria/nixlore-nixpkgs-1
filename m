From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srs: init at 5.0-r2
Date: Mon, 08 Apr 2024 18:49:40 +0000
Message-ID: <302611.c2043447074@nixpkgs.nixlore.dev>
In-Reply-To: <302611@nixpkgs.nixlore.dev>
References: <302611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302611#issuecomment-2043447074
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does it makes sense that I add this helper tool src-setup?

This packaging work is great enough I think, introducing extra dependence in the package is unnecessary, maybe the work that creates dir structure could be done by a nixos module or systemd service later, to make this more easy to use.
