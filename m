From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent QGIS can only be run as root on non-NixOS
Date: Mon, 25 Nov 2024 14:47:41 +0000
Message-ID: <356000.c2498224883@nixpkgs.nixlore.dev>
In-Reply-To: <356000@nixpkgs.nixlore.dev>
References: <356000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356000#issuecomment-2498224883
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've asked for info on the matrix room. Apparently, it's a known problem for mesa < 24.3. You can use this workaround or nixgl for now: https://github.com/nix-community/nixGL
