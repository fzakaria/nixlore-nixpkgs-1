From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: run systemd-run with / as the working directory
Date: Thu, 12 Jun 2025 14:02:46 +0000
Message-ID: <416132.c2966911972@nixpkgs.nixlore.dev>
In-Reply-To: <416132@nixpkgs.nixlore.dev>
References: <416132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416132#issuecomment-2966911972
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'd prefer to backport, the without this change you can run into weird issues that aren't trivial to debug.
