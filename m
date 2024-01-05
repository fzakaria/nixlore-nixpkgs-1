From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Fri, 05 Jan 2024 02:11:15 +0000
Message-ID: <278811.c1878020780@nixpkgs.nixlore.dev>
In-Reply-To: <278811@nixpkgs.nixlore.dev>
References: <278811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278811#issuecomment-1878020780
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't you use a bind mount on top of the existing state directory? Systemd handles that extremly well. In fact, I wonder whether it could run as `DynamicUser`, which would conflict with this change.
