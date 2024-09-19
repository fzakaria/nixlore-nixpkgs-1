From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: some systemd options are too strict
Date: Thu, 19 Sep 2024 03:01:42 +0000
Message-ID: <342337.c2359880426@nixpkgs.nixlore.dev>
In-Reply-To: <342337@nixpkgs.nixlore.dev>
References: <342337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342337#issuecomment-2359880426
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, systemd.services.NAME.serviceConfig.ReadWritePaths doesn't support "-" or "+" qualifiers, unlike upstream systemd (see man systemd.exec).

Why do you say this? I'm able to build a system with that just fine, on both 24.05 and unstable.
