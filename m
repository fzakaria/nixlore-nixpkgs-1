From: "Suya1671" <Suya1671@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obsidian: fix wayland support
Date: Sun, 04 Feb 2024 10:28:57 +0000
Message-ID: <284971.c1925686899@nixpkgs.nixlore.dev>
In-Reply-To: <284971@nixpkgs.nixlore.dev>
References: <284971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284971#issuecomment-1925686899
X-GitHub-Login: Suya1671
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use this (by copy pasting the modified file into my packages directory and then importing the custom package) and it seems to fail with the following error:

![image](https://github.com/NixOS/nixpkgs/assets/45307955/67f0433d-08fe-4b39-ba96-1c5f5fcb2c20)
Running on hyprland and latest nixos-unstable.

EDIT: seems to work when downgrading electron to electron_24
