From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use --pipe instead of --pty in systemd-run
Date: Wed, 25 Oct 2023 16:03:43 +0000
Message-ID: <263360.c1779602531@nixpkgs.nixlore.dev>
In-Reply-To: <263360@nixpkgs.nixlore.dev>
References: <263360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263360#issuecomment-1779602531
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue that I see is that this is essentially an issue with `--pipe`, and will probably affect any test that uses `nixos-rebuild`.
