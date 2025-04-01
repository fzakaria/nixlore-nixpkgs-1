From: "body20002" <body20002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xdg-desktop-portal-termfilechooser: init at 0.4.0
Date: Tue, 01 Apr 2025 01:02:04 +0000
Message-ID: <372528.c2767759463@nixpkgs.nixlore.dev>
In-Reply-To: <372528@nixpkgs.nixlore.dev>
References: <372528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372528#issuecomment-2767759463
X-GitHub-Login: body20002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anninzy it's probably something with your `yazi-wrapper.sh` try use the default one
also you shouldn't really run it like this, instead it should be enabled using systemd.
check your `systemctl --user status xdg-desktop-portal-termfilechooser.service`
