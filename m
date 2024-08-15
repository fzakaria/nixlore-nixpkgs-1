From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-emoji: 3.4.0 -> 3.4.1 + 4.0.0; rofi-emoji-wayland: init
Date: Thu, 15 Aug 2024 09:48:12 +0000
Message-ID: <329531.c2290988943@nixpkgs.nixlore.dev>
In-Reply-To: <329531@nixpkgs.nixlore.dev>
References: <329531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329531#issuecomment-2290988943
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it impossible to override rofi-emoji or rofi-emoji-wayland (as they are no longer attribute pointing to a `callPackage`d package). At the same time, this plugin is not an isolated case. Maybe we should consider using scope (like `rofiPlugins`) instead.
