From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild output within nixos-enter is confusing
Date: Sat, 16 Nov 2024 10:28:32 +0000
Message-ID: <356432.c2480508047@nixpkgs.nixlore.dev>
In-Reply-To: <356432@nixpkgs.nixlore.dev>
References: <356432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356432#issuecomment-2480508047
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @roberth since this will probably go to the new `apply` script instead of `nixos-rebuild-ng` (the plan for now is to not reimplement the `systemd-run` logic and instead leave it to the `apply` script, but this may change of course).
