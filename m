From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.luit: refactor && migrate to pkgs/by-name
Date: Fri, 08 Nov 2024 11:23:37 +0000
Message-ID: <351492.c2464466037@nixpkgs.nixlore.dev>
In-Reply-To: <351492@nixpkgs.nixlore.dev>
References: <351492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351492#issuecomment-2464466037
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All xorg packages have been updated in the last 3.5 years, e.g. `xf86-video-voodoo` in 2023. This doesn't seem like dead upstream to me. Also, even though X11 is being replaced with Wayland, I think it will continue to stick around for at least 10 years, maybe even 20. (Assuming the world doesn't end before that.)
