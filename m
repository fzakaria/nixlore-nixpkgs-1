From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Laptop enters suspend even when in use
Date: Mon, 11 Nov 2024 18:54:57 +0000
Message-ID: <318397.c2468833921@nixpkgs.nixlore.dev>
In-Reply-To: <318397@nixpkgs.nixlore.dev>
References: <318397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318397#issuecomment-2468833921
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are other reports of this on gnome-settings-daemon: https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/issues/771 (Repeated suspend loop on resume). I've been experiencing this problem for a while on my nvidia machine, and I do have nvidia power management enabled.

https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/issues/611 (Suspend in multiseat not working correctly: One seat causes the entire installation to go into suspend mode).
