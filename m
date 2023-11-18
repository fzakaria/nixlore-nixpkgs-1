From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.scs: fix build; 3.2.3 -> 3.2.4
Date: Sat, 18 Nov 2023 12:24:42 +0000
Message-ID: <268178.c1817495152@nixpkgs.nixlore.dev>
In-Reply-To: <268178@nixpkgs.nixlore.dev>
References: <268178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268178#issuecomment-1817495152
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Annoying that they don't use pkg-config for that.

yeah -- i don't know meson well, but changing cc.find_library -> dependency and adding pkg-config works well on linux -- no env vars needed.
