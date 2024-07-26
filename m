From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: set sysconfdir as /etc
Date: Fri, 26 Jul 2024 03:29:50 +0000
Message-ID: <329269.c2251893785@nixpkgs.nixlore.dev>
In-Reply-To: <329269@nixpkgs.nixlore.dev>
References: <329269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329269#issuecomment-2251893785
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I have seen packages that look for files in /var and /etc.

Nonetheless `mpv` needs to be patched in order to be built with hardcoded `/etc`,  since it tries to install files at `/etc`.
