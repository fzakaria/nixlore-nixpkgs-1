From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Mon, 27 May 2024 16:20:32 +0000
Message-ID: <315127.c2133794098@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2133794098
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main error seems to be `SDL error log [debug]: Couldn't find matching GLX visual`.

@M1N0RM1N3R  Have you properly set up graphics drivers on Pop!_OS? Please show the output of `glxinfo` (`nix run nixpkgs#glxinfo`).
