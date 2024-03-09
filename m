From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell acting strangely with mesa unstable on wayland
Date: Sat, 09 Mar 2024 16:15:24 +0000
Message-ID: <293581.c1986901677@nixpkgs.nixlore.dev>
In-Reply-To: <293581@nixpkgs.nixlore.dev>
References: <293581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293581#issuecomment-1986901677
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Notably, this happens when gnome-shell and mesa are both on unstable.

Unfortunately this isn't necessarily enough - there's so much that can go wrong if you use Mesa from a different channel (or even if you just use certain graphical applications from a different channel).
