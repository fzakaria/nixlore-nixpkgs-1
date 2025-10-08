From: "Seeker0472" <Seeker0472@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zotero{,-beta}: refactor & update
Date: Wed, 08 Oct 2025 12:39:11 +0000
Message-ID: <409474.c3381323456@nixpkgs.nixlore.dev>
In-Reply-To: <409474@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474#issuecomment-3381323456
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the lastest commit (`b51f443dbfd858cd450f71b2535f75c673f4c099`),this issue persists ([full log here](https://pastebin.com/tsCcHnzV))

I noticed that the warnings about `Fontconfig` seems to diminish,but it's still complaining about `EGL library`.

I'm using hyprland btw, i think the `EGL` library might be required when running under Wayland.
