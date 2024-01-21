From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebGL broken in firefox-bin 121.0.1
Date: Sun, 21 Jan 2024 09:01:41 +0000
Message-ID: <282112.c1902560386@nixpkgs.nixlore.dev>
In-Reply-To: <282112@nixpkgs.nixlore.dev>
References: <282112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282112#issuecomment-1902560386
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebGL works when Mesa is rolled back to 6fe9a866d91219a496a9bb9115bbc27711c88173 but not abd1d7f93319df76c6fee7aee7ecd39ec6136d62.  I'm also using NixOS 23.11, so it might the cause.

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.1115.5de0b32be6e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
