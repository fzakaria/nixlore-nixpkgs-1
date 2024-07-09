From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j4-dmenu-desktop: mark as linux only
Date: Tue, 09 Jul 2024 16:16:49 +0000
Message-ID: <323548.c2218120183@nixpkgs.nixlore.dev>
In-Reply-To: <323548@nixpkgs.nixlore.dev>
References: <323548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323548#issuecomment-2218120183
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's wrong with j4-dmenu-desktop on darwin?

Hi, it was failing to compile on [Hydra](https://hydra.nixos.org/build/262088665), and I don't think macOS uses the `.desktop` file approach for launching desktop applications, therefore I disabled it for darwin.
