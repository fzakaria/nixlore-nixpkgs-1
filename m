From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: waydroid service cannot be manually stopped completely (automatically starts again)
Date: Fri, 16 Aug 2024 08:07:48 +0000
Message-ID: <334687.c2293034783@nixpkgs.nixlore.dev>
In-Reply-To: <334687@nixpkgs.nixlore.dev>
References: <334687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334687#issuecomment-2293034783
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_I fixed my post, where `ExecStopPost` was missing (because I overridden it). So, `waydroid session stop` actually causes systemd service to start again._
