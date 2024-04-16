From: "zanok" <zanok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord fails to start
Date: Tue, 16 Apr 2024 02:46:00 +0000
Message-ID: <303157.c2058133345@nixpkgs.nixlore.dev>
In-Reply-To: <303157@nixpkgs.nixlore.dev>
References: <303157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303157#issuecomment-2058133345
X-GitHub-Login: zanok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this issue. It didn't start until I added nvidia drivers to my configuration.

A better work around to get discord to launch without nuking the `.config/discord` folder is to disable Hardware Acceleration in `Settings > Advanced`

My system is currently using Nvidia 550.67 with Wayland
