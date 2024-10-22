From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: keep the `utillinux` alias until `node2nix` is phased out
Date: Tue, 22 Oct 2024 17:37:29 +0000
Message-ID: <349783.c2429874226@nixpkgs.nixlore.dev>
In-Reply-To: <349783@nixpkgs.nixlore.dev>
References: <349783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349783#issuecomment-2429874226
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks my `nixos-rebuild --switch` with:

> error: 'utillinux' has been renamed to/replaced by 'util-linux'

because of https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-env.nix#L7
