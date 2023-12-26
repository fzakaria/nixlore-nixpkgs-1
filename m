From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR crashes
Date: Tue, 26 Dec 2023 13:37:46 +0000
Message-ID: <276835.c1869552971@nixpkgs.nixlore.dev>
In-Reply-To: <276835@nixpkgs.nixlore.dev>
References: <276835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276835#issuecomment-1869552971
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was working for me a week ago or so with an 6800XT on X11. What's the actual error? Check `journalctl --user` aswell as the SteamVR logs in Steam's log dir.
