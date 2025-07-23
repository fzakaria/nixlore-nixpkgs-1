From: "andi242" <andi242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-wayland-extra: init at 0.7.0, python3Packages.streamcontroller-streamdeck: init at 0.1.5, Streamcontroller: 1.5.0-beta.8 -> 1.5.0-beta.12
Date: Wed, 23 Jul 2025 05:11:38 +0000
Message-ID: <416567.c3105710241@nixpkgs.nixlore.dev>
In-Reply-To: <416567@nixpkgs.nixlore.dev>
References: <416567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416567#issuecomment-3105710241
X-GitHub-Login: andi242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the breaking of `textual` also broke `streamcontroller 1.5.0-beta.8` so we might really need this update to .11 with a fixed version textual. 
unfortunately the unbreaking of the textual seems to be stale https://github.com/NixOS/nixpkgs/pull/425707 and just reverting tree-sitter packages to an earlier version, which would not be enough for streamcontroller, right?

beta.11 is not available, while beta.8 is preventing system builds and updating all other packages that need updates, so a bit of a lock up at least for my setup.
Switched to flatpak instead, which is a bummer, but at least it works.
