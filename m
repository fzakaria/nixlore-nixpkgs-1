From: "rawlines" <rawlines@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Microphone detected but no Sound recieved
Date: Thu, 01 Aug 2024 20:34:47 +0000
Message-ID: <271847.c2263934974@nixpkgs.nixlore.dev>
In-Reply-To: <271847@nixpkgs.nixlore.dev>
References: <271847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271847#issuecomment-2263934974
X-GitHub-Login: rawlines
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deleting `~/.local/state/wireplumber` and rebooting fixed it for me

This has fixed my problem!!, no need to reboot just restart the services:
`systemctl --user start pipewire-pulse pipewire wireplumber`

how did you come to this solution?
