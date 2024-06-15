From: "jwijenbergh" <jwijenbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: install proper session .desktop files for both xorg and wayland
Date: Sat, 15 Jun 2024 08:36:44 +0000
Message-ID: <316239.r2120275313@nixpkgs.nixlore.dev>
In-Reply-To: <316239@nixpkgs.nixlore.dev>
References: <316239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316239#pullrequestreview-2120275313
X-GitHub-Login: jwijenbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot for making these changes. Looks good to me. Should we maybe move qtile later to `programs.qtile`? Most wayland compositors do that, but I'm not sure for qtile as it also supports x11

Reviewed-by: jwijenbergh <jwijenbergh@users.noreply.github.com>
