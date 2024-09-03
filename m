From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages.hmr_enabler: init at 0-unstable-2024-08-24
Date: Tue, 03 Sep 2024 07:26:49 +0000
Message-ID: <328634.c2325790188@nixpkgs.nixlore.dev>
In-Reply-To: <328634@nixpkgs.nixlore.dev>
References: <328634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328634#issuecomment-2325790188
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I'm unable to find a way to override composer version or postInstall (which is done in `composerInstallInstallHook`), so this is a bit pore complicated now but it works :)
