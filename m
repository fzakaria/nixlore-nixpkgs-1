From: "hcwf" <hcwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synology Client: Needing rewrapping with wrapQtAppsHook
Date: Wed, 22 Jul 2026 18:27:30 +0000
Message-ID: <310505.c5049898567@nixpkgs.nixlore.dev>
In-Reply-To: <310505@nixpkgs.nixlore.dev>
References: <310505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310505#issuecomment-5049898567
X-GitHub-Login: hcwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same issue. Using Claude I was able to fix it by removing the folder `~/.SynologyDrive/SynologyDrive.app/` and relaunching synology-drive.

Thank you, that finally fixed this issue for me!
