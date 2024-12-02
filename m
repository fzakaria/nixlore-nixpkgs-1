From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: propagate wayland
Date: Mon, 02 Dec 2024 11:07:14 +0000
Message-ID: <359559.c2511234232@nixpkgs.nixlore.dev>
In-Reply-To: <359559@nixpkgs.nixlore.dev>
References: <359559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359559#issuecomment-2511234232
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anything, I would rather think it's caused by some change in propagated deps (perhaps qtwayland's?) rather than gcc bump

https://github.com/desktop-app/lib_webview/pull/117 fixed a real issue.

> qtwayland is built without wayland_compositor_quick feature

No, the issue is that qtwayland apparently does not propagate wayland. I have added it here and it now builds successfully.
