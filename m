From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: run `nix build` commands in temporary directory
Date: Mon, 16 Jun 2025 11:44:47 +0000
Message-ID: <417203.c2976229178@nixpkgs.nixlore.dev>
In-Reply-To: <417203@nixpkgs.nixlore.dev>
References: <417203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417203#issuecomment-2976229178
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this really handle things right if someone runs `nixos-rebuild --flake path:./foo`? Or any other similar construction? That's what I was talking about when I said it was error prone.
