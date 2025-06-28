From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/opencloud: no default user
Date: Sat, 28 Jun 2025 16:10:53 +0000
Message-ID: <420768.c3015630589@nixpkgs.nixlore.dev>
In-Reply-To: <420768@nixpkgs.nixlore.dev>
References: <420768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420768#issuecomment-3015630589
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for report. According to [this documentation](https://docs.opencloud.eu/docs/admin/getting-started/container/docker#3--initialize-opencloud-first-time-setup), you can set `IDM_ADMIN_PASSWORD=admin` in the file specified by `services.opencloud.environmentFile` to define the default admin password, or check the log output with `journalctl -xeu opencloud` after init to find it.
