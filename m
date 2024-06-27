From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: remove gnome_vfs & GConf
Date: Thu, 27 Jun 2024 19:45:36 +0000
Message-ID: <322831.r2146371967@nixpkgs.nixlore.dev>
In-Reply-To: <322831@nixpkgs.nixlore.dev>
References: <322831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322831#pullrequestreview-2146371967
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Approved, @jtojnar do you want to change it to `gtk3` here or should I just merge it?

Ideally I would like this closer to [jetbrains](https://github.com/NixOS/nixpkgs/blob/2893f56de08021cffd9b6b6dfc70fd9ccd51eb60/pkgs/applications/editors/jetbrains/bin/linux.nix#L91), android-studio is a defacto jetbrains product anyway.

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
