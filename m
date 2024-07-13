From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: patch gamescopereaper path
Date: Sat, 13 Jul 2024 17:55:39 +0000
Message-ID: <326868.c2227020710@nixpkgs.nixlore.dev>
In-Reply-To: <326868@nixpkgs.nixlore.dev>
References: <326868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326868#issuecomment-2227020710
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this fixes `programs.gamescope.enable` without adding gamescope to `environment.systemPackages`
