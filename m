From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_29-bin: mark as insecure because it's EOL, electron-source.electron_29: remove as it's EOL
Date: Mon, 19 Aug 2024 16:22:45 +0000
Message-ID: <335850.c2296961834@nixpkgs.nixlore.dev>
In-Reply-To: <335850@nixpkgs.nixlore.dev>
References: <335850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335850#issuecomment-2296961834
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure I fully understood what I should do.
Should I create a PR for Antares with the value knownVulnerability set to the same as you for electron29 ?
Or will nix prevent user automatically because Antares depend in electron29.
I can also just quickly create a PR to switch to electron30 which seems supported.
