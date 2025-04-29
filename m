From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf: 0-unstable-2025-02-04 -> 0-unstable-2025-04-11; bump to latest version
Date: Tue, 29 Apr 2025 20:55:38 +0000
Message-ID: <402904.c2840223822@nixpkgs.nixlore.dev>
In-Reply-To: <402904@nixpkgs.nixlore.dev>
References: <402904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402904#issuecomment-2840223822
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could add an `updateScript` while you're at it. Something like
```
passthru.updateScript = nix-update-script { extraArgs = lib.singleton "--version=branch"; };
```
should do.
