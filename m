From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix placeholder values in sunshine.desktop
Date: Tue, 28 Jan 2025 20:28:47 +0000
Message-ID: <377071.c2619992878@nixpkgs.nixlore.dev>
In-Reply-To: <377071@nixpkgs.nixlore.dev>
References: <377071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377071#issuecomment-2619992878
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest `Exec=gio launch /run/current-system/sw/share/applications/sunshine_terminal.desktop` instead, for reasons outlined in #308324
