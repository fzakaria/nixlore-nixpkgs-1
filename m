From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: add wayland support
Date: Fri, 16 Aug 2024 13:37:59 +0000
Message-ID: <335099.c2293529245@nixpkgs.nixlore.dev>
In-Reply-To: <335099@nixpkgs.nixlore.dev>
References: <335099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335099#issuecomment-2293529245
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, why

As wayland is a replacement for X11. When using wayland, X11 would be unnecessary, I suppose.

By including X11 dependencies you are getting yourself a lot of bloat if that is unused. And there are lot of X11 dependencies.

> and which ones?

I don't know. You could test commenting X11 dependencies and see what isn't required.

I don't claim any domain knowledge on these topics (X11, Wayland, Godot dependencies).
