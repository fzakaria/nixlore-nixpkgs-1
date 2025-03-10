From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init
Date: Mon, 10 Mar 2025 21:22:34 +0000
Message-ID: <371091.c2711872595@nixpkgs.nixlore.dev>
In-Reply-To: <371091@nixpkgs.nixlore.dev>
References: <371091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371091#issuecomment-2711872595
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> out of curiosity, what did you settle on? I'm trying it for my homelab, but I was thinking about using it at work (where we're running authentik, but I'm looking for an alternative because it's too much memory hungry for just a handful of logins a day,,,)

Right now we are using pocket id, but it's not a drop-in replacement: https://github.com/NixOS/nixpkgs/pull/381867
