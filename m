From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: many apps don't react at ctrl+backspace
Date: Tue, 04 Feb 2025 12:29:26 +0000
Message-ID: <320799.c2633763710@nixpkgs.nixlore.dev>
In-Reply-To: <320799@nixpkgs.nixlore.dev>
References: <320799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320799#issuecomment-2633763710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The settings being reset on reboot with empty `xkb-options` will be fixed in GNOME 48: https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/merge_requests/373
