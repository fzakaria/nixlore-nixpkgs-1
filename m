From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uiua: 0.8.0 -> 0.9.5
Date: Mon, 26 Feb 2024 13:03:45 +0000
Message-ID: <291447.c1964099183@nixpkgs.nixlore.dev>
In-Reply-To: <291447@nixpkgs.nixlore.dev>
References: <291447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291447#issuecomment-1964099183
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked it and running `nix-update -u uiua --commit` will only commit the `uiua` version change and not the extension. Hopefully r-ryantm doesn't use this `--commit` flag but its own system. I'll look into it.
(btw, this is the only place currently in nixpkgs where a vscode-extension is updated in an update script)
