From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-typify: 0.0.14 -> 0.1.0
Date: Sun, 11 Aug 2024 22:42:20 +0000
Message-ID: <333558.c2282912755@nixpkgs.nixlore.dev>
In-Reply-To: <333558@nixpkgs.nixlore.dev>
References: <333558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333558#issuecomment-2282912755
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/259477117

> IDK if that's expected

Looks like you don't have rustfmt in PATH. You could wrap cargo-typify to make it more hermetic, or not and save the rebuilds. Your call mr maintainer :)
