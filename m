From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: add systemd files
Date: Sat, 11 Jan 2025 14:13:52 +0000
Message-ID: <291353.c2585282577@nixpkgs.nixlore.dev>
In-Reply-To: <291353@nixpkgs.nixlore.dev>
References: <291353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291353#issuecomment-2585282577
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is interested, please have a look at https://github.com/NixOS/nixpkgs/pull/372935 ; I just made a nixos module for it, that includes additional features like automated postgresql dumps to rustic and exporting JSON results as prometheus metrics :)

This being said I only tried it out with the REST server backend, so it's very possible that I'm missing some configuration parameters for OpenDAL and/or rclone. Please let me know if there's anything in the API that would be impossible to support with these; and if not we can hopefully land and incrementally improve on it!
