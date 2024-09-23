From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wyoming-satellite service fails to start
Date: Mon, 23 Sep 2024 10:04:56 +0000
Message-ID: <343921.c2367761045@nixpkgs.nixlore.dev>
In-Reply-To: <343921@nixpkgs.nixlore.dev>
References: <343921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343921#issuecomment-2367761045
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so what is happening is that it ignores the shebang and falls back to bash, because it can't execute the binary.

It looks like bad cross, or no system set in a nixpkgs import.
