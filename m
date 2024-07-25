From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: add progress to swapfile creation
Date: Thu, 25 Jul 2024 09:08:45 +0000
Message-ID: <328030.c2249847084@nixpkgs.nixlore.dev>
In-Reply-To: <328030@nixpkgs.nixlore.dev>
References: <328030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328030#issuecomment-2249847084
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not maintaining NixOS and I'm not familiar with the unwritten rules and principles. But from a cursory look I'm not sure we should unconditionally add verbosity. Also I don't know how all of that is handled: do we maybe already log shell lines in systemd as with `set -x`? Is there any mechanism to control log verbosity? How will `status=progress` behave in the logs? I've only ever used it interactively.
