From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron_31-bin: mark as insecure because it's EOL, electron-source.electron_31: remove as it's EOL
Date: Wed, 15 Jan 2025 12:27:07 +0000
Message-ID: <370758.c2592676765@nixpkgs.nixlore.dev>
In-Reply-To: <370758@nixpkgs.nixlore.dev>
References: <370758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370758#issuecomment-2592676765
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why webcord-vencord is broken, it has been updated and tested.

It's still pinned to `electron_31`: https://github.com/NixOS/nixpkgs/blob/ae2fb9f1fb5fcf17fb59f25c2a881c170c501d6f/pkgs/top-level/all-packages.nix#L15725

Only `webcord` was updated, not `webcord-vencord`
