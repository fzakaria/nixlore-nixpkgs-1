From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinysparql: add patch making the dbus optional
Date: Thu, 10 Jul 2025 18:28:08 +0000
Message-ID: <424119.c3058492641@nixpkgs.nixlore.dev>
In-Reply-To: <424119@nixpkgs.nixlore.dev>
References: <424119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424119#issuecomment-3058492641
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see! D-Bus was only made optional in https://gitlab.gnome.org/GNOME/tinysparql/-/commit/31b5a793cd40cdce032e0f7d7c3ef7841c6e3691, which is not in a release yet.  Maybe it would be better to backport that patch instead?
