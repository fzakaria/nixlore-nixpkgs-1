From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gg-jj: gtk error dispatching to wayland display
Date: Wed, 04 Jun 2025 15:20:45 +0000
Message-ID: <413937.c2940443655@nixpkgs.nixlore.dev>
In-Reply-To: <413937@nixpkgs.nixlore.dev>
References: <413937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413937#issuecomment-2940443655
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If none of the Tauri apps work then this is a general issue with Tauri on Plasma/KWin then... It's still strange that it's happening. I would then suggest trying to run Epiphany, and if that doesn't work then it's a WebkitGTK issue, otherwise it's a Tauri issue.

Either way, this is not specific to gg and so I wouldn't suggest opening an issue there.
