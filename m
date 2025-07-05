From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sm64ex: Executable not added into PATH.
Date: Sat, 05 Jul 2025 18:06:11 +0000
Message-ID: <422727.c3039509830@nixpkgs.nixlore.dev>
In-Reply-To: <422727@nixpkgs.nixlore.dev>
References: <422727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422727#issuecomment-3039509830
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There also seems to be a problem where any settings written into `programs.sm64ex.settings` are being written into `~/.local/share/sm64pc/sm64config.txt` rather than `~/.local/share/sm64ex/sm64config.txt`.
So no settings are applied.

EDIT - This may be an issue with home-manager's implementation of sm64ex.
