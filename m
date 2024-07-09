From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/git: Install git by default
Date: Tue, 09 Jul 2024 21:28:59 +0000
Message-ID: <325925.c2218762603@nixpkgs.nixlore.dev>
In-Reply-To: <325925@nixpkgs.nixlore.dev>
References: <325925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325925#issuecomment-2218762603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixes #325924

That issue doesn't really explain the motivation.

Why would we want to install git by default on eg a server?

Is this maybe about flakes requiring git? Than we could make this depended on settings.experimental containing flakes instead.
