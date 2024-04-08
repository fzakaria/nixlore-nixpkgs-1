From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/gnome: make wrapGAppsHook4 more discoverable
Date: Mon, 08 Apr 2024 18:33:29 +0000
Message-ID: <302599.c2043417260@nixpkgs.nixlore.dev>
In-Reply-To: <302599@nixpkgs.nixlore.dev>
References: <302599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302599#issuecomment-2043417260
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it a bit more, maybe we should rename the `wrapGAppsHook` to `wrapGAppsHook3`. That way, people will hopefully think twice about using it.

Probably best wait after #291339 is merged, though, to reduce the conflicts.
