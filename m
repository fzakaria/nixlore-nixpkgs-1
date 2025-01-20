From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: switching not working with run0
Date: Mon, 20 Jan 2025 20:14:07 +0000
Message-ID: <331484.c2603171775@nixpkgs.nixlore.dev>
In-Reply-To: <331484@nixpkgs.nixlore.dev>
References: <331484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331484#issuecomment-2603171775
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed by nixos-rebuild-ng which will be the new default soon. It can be enabled with `system.rebuild.enableNg`.
