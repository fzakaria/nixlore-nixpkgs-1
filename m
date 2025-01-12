From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage containers can't runt nix-friendly `#!/usr/bin/env bash` script
Date: Sun, 12 Jan 2025 10:22:20 +0000
Message-ID: <373143.c2585674943@nixpkgs.nixlore.dev>
In-Reply-To: <373143@nixpkgs.nixlore.dev>
References: <373143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373143#issuecomment-2585674943
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware I can work around this issue by doing `/usr/bin -> /bin` symlink in `extraCommands` but it _is_ a workaround, not a solution imho. It also breaks when there is a `fromImage` based on, say, Debian, which has a symlink in the opposite direction.
