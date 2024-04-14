From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Installation Issue: Crashes on Launch from nixpkgs-23.11, release-23.11, or unstable Branches.
Date: Sun, 14 Apr 2024 11:39:08 +0000
Message-ID: <278284.c2054019757@nixpkgs.nixlore.dev>
In-Reply-To: <278284@nixpkgs.nixlore.dev>
References: <278284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278284#issuecomment-2054019757
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nicomem Weird as I had to add the rocm package in my hardware configuration (extraPackages field, else `davinci-resolve` would not work) despite being on an AMD only machine on NixOS 23-11 stable.

The hardware profile are automatically activated ? Or are they detected at installation time ? when running the kinda of `nixos-generate-configuration` command?
