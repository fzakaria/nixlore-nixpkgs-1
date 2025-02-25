From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.github.copilot{-,-chat}: 1.{266.1363 -> 275.0}, 0.24.202502{0602 -> 1302}
Date: Tue, 25 Feb 2025 14:06:37 +0000
Message-ID: <384899.c2682091297@nixpkgs.nixlore.dev>
In-Reply-To: <384899@nixpkgs.nixlore.dev>
References: <384899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384899#issuecomment-2682091297
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sadly, I don't have much knowledge with `nix-update-script` or similar tool, so I won't be able to help.

`nix-update-script` is just a wrapper for `nix-update` I don't think it's
possible to use `nix-update` to update extensions, so most likely the script
will need custom logic
