From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: set ozone-platform-hint=auto for wayland
Date: Wed, 30 Apr 2025 21:48:47 +0000
Message-ID: <403005.c2843373562@nixpkgs.nixlore.dev>
In-Reply-To: <403005@nixpkgs.nixlore.dev>
References: <403005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403005#issuecomment-2843373562
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant nixos unstable. I'm currently using nixpkgs from my branch and cursor from there. It works for me regardless if I start it as `cursor --ozone-platform-hint=x11` or `cursor --ozone-platform-hint=auto` (the default on my branch and this PR). I have KWin Debug Console open to confirm it boots up as an X11 window with the first variant and a wayland window with the second.
