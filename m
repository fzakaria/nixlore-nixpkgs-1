From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio support for Dell XPS 13 (9320)
Date: Fri, 08 Mar 2024 14:38:47 +0000
Message-ID: <294048.c1985809245@nixpkgs.nixlore.dev>
In-Reply-To: <294048@nixpkgs.nixlore.dev>
References: <294048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294048#issuecomment-1985809245
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it does not make sense to automatically apply it, then yes.

Note that if you do not want to run it every time you poweroff/poweron, you need to have `sound.enable = true;` as it runs `alsactl --store` that seems to be needed.
