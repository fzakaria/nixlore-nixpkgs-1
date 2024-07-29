From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 29 Jul 2024 17:14:01 +0000
Message-ID: <313497.rc1695582327@nixpkgs.nixlore.dev>
In-Reply-To: <313497.patch.bda9821b11c3@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev> <313497.patch.bda9821b11c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#discussion_r1695582327
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/nixos-option.8 b/pkgs/tools/nix/nixos-option/nixos-option.8

The manpage still has some room for improvements, and I haven't figured out how's specifying a non-flake directory working. The `NIXOS_CONFIG` can still be useful but seems not implemented? Maybe just add some simple processing in the script
