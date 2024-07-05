From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio no window and fails to screen capture on Wayland after update to Qt 6.7.0
Date: Fri, 05 Jul 2024 13:06:24 +0000
Message-ID: <307271.c2210846827@nixpkgs.nixlore.dev>
In-Reply-To: <307271@nixpkgs.nixlore.dev>
References: <307271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307271#issuecomment-2210846827
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Screen capture works fine, so this is obviously a configuration issue. Probably forgot to export some envvar to the systemd/dbus user environment, in any case I don't see any evidence that this is an OBS issue.
