From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_vscode_1.99.3_=E2=86=92_1.100?=
Date: Sat, 10 May 2025 12:07:01 +0000
Message-ID: <405528.c2868781917@nixpkgs.nixlore.dev>
In-Reply-To: <405528@nixpkgs.nixlore.dev>
References: <405528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405528#issuecomment-2868781917
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess #392444 is relevant for this.

However, for me the simple version+hash bump does seem to work. I don't see any verification errors. Specifically, `ms-toolsai.jupyter` loads for me. This is when I run the update script, build the new package, and then run `./result/bin/vscode`.
I should note here that that would be how I normally use vscode, since I don't use the nixos (or home-manager) module.
