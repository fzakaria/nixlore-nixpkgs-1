From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: add options to bypass sandboxing
Date: Sat, 20 Jul 2024 16:51:23 +0000
Message-ID: <305076.c2241205013@nixpkgs.nixlore.dev>
In-Reply-To: <305076@nixpkgs.nixlore.dev>
References: <305076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305076#issuecomment-2241205013
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change disabling the so-called sandbox will run ollama as root, which is a serious foot gun.

The alternative would have been to just create a bind mount on top of `/var/lib/ollama`.
