From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: seaf-server installing unstable branch fails (Unsupported upgrade)
Date: Fri, 22 Nov 2024 19:24:39 +0000
Message-ID: <352657.c2494630226@nixpkgs.nixlore.dev>
In-Reply-To: <352657@nixpkgs.nixlore.dev>
References: <352657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352657#issuecomment-2494630226
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the initial admin password is tested here:
https://github.com/NixOS/nixpkgs/blob/073099d0f7a1fe42490ba95f7295f78434004197/nixos/tests/seafile.nix#L19
https://hydra.nixos.org/build/279532196/log

As you can see the same `SyntaxWarnings` appear even as the test succeeded; they aren't the cause of your problem. I can't see anything in your configuration that would break this unfortunately. Could you provide full start-to-stop logs of seahub and seafile-server?
