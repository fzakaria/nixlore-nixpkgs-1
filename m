From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal-gtk: does not set DISPLAY= properly on X11, fails to start
Date: Mon, 26 May 2025 14:22:18 +0000
Message-ID: <396840.c2909917112@nixpkgs.nixlore.dev>
In-Reply-To: <396840@nixpkgs.nixlore.dev>
References: <396840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396840#issuecomment-2909917112
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also be caused by timing issues if your WM/desktop env imports env vars into the session but does it after or part of the target that starts xdg portal services.
