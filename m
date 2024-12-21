From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ppp: adopt, cleanups, add systemd sd-notify & PAM support
Date: Sat, 21 Dec 2024 10:02:15 +0000
Message-ID: <366940.c2558070975@nixpkgs.nixlore.dev>
In-Reply-To: <366940@nixpkgs.nixlore.dev>
References: <366940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366940#issuecomment-2558070975
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like module adoption is using `pkgs` outside of the scope called with this parameter?

Sorry, I should have tested the NixOS test locally. It now passed on `aarch64-linux`.
