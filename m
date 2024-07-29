From: "jervw" <jervw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Mon, 29 Jul 2024 03:07:08 +0000
Message-ID: <323397.c2254855803@nixpkgs.nixlore.dev>
In-Reply-To: <323397@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#issuecomment-2254855803
X-GitHub-Login: jervw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been testing the package for nearly a week and have encountered two minor issues. First, CJK characters are not rendering at all. Second, I'm wondering if native Wayland support is possible. I haven't tested the upstream Snap or Flatpak packages to see if they currently support Wayland at all.
