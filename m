From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: fix reverse logical of set systemd PATH
Date: Sun, 17 Nov 2024 09:22:27 +0000
Message-ID: <356670.r2440901968@nixpkgs.nixlore.dev>
In-Reply-To: <356670@nixpkgs.nixlore.dev>
References: <356670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356670#pullrequestreview-2440901968
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It's not incorrect, as we need to enable this only on Hyprland versions older than 41.2. 

Honestly this option is not needed anymore and we should probably remove this
