From: "joshlupo" <joshlupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azuredatastudio package is missing libsecret.so in RPATH
Date: Sun, 01 Dec 2024 19:28:35 +0000
Message-ID: <294948.c2510218620@nixpkgs.nixlore.dev>
In-Reply-To: <294948@nixpkgs.nixlore.dev>
References: <294948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294948#issuecomment-2510218620
X-GitHub-Login: joshlupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this might be fixed by #292362 too

The issue still persists in NixOS 24.11 and perhaps this didn't make the cut?   Passwords are not saved and the warning when you open azuredatastudio says "You're running in a GNOME environment but the OS keyring is not available for encryption. Ensure you have gnome-keyring or another libsecret compatible implementation installed and running."

The overlay still works though.
