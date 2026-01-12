From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i18n.inputMethod.ibus: add waylandFrontend option
Date: Mon, 12 Jan 2026 19:39:13 +0000
Message-ID: <384689.c3740193475@nixpkgs.nixlore.dev>
In-Reply-To: <384689@nixpkgs.nixlore.dev>
References: <384689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384689#issuecomment-3740193475
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is incomplete - removing the env vars isn't sufficient to make ibus happy on wayland, it still launches an "IBus should be called from the desktop session in …" popup for me, testing on plasma wayland on unstable.
