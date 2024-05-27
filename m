From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synology Client: Needing rewrapping with wrapQtAppsHook
Date: Mon, 27 May 2024 20:57:19 +0000
Message-ID: <310505.c2134040704@nixpkgs.nixlore.dev>
In-Reply-To: <310505@nixpkgs.nixlore.dev>
References: <310505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310505#issuecomment-2134040704
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was unable to reproduce the issue this evening on Plasma6. I made a project for reproduction here: https://git.moritzboeh.me/moritz/synology-drive-vm I will try hyprland tomorrow. Could you try deleting `~/.SynologyDrive/SynologyDrive.app/` in the meantime? This has resolved issues in the past if I remember correctly...

Quick check: removing .SynologyDrive fixes the startup problem (good to know!), tomorrow I'll try the build.
