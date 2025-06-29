From: "rehmano" <rehmano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bolt-launcher: RS3 crashes on loading window
Date: Sun, 29 Jun 2025 11:42:01 +0000
Message-ID: <420049.c3016622057@nixpkgs.nixlore.dev>
In-Reply-To: <420049@nixpkgs.nixlore.dev>
References: <420049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420049#issuecomment-3016622057
X-GitHub-Login: rehmano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be some issue related to SDL doing some weird wayland shenanigans, using `/usr/bin/env SDL_VIDEODRIVER=x11 %command%` as an RS3 launch option in the bolt settings seems to fix it.
