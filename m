From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng tries to use the experimental CLI when it shouldn't
Date: Tue, 24 Jun 2025 14:49:15 +0000
Message-ID: <419576.c3000818810@nixpkgs.nixlore.dev>
In-Reply-To: <419576@nixpkgs.nixlore.dev>
References: <419576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419576#issuecomment-3000818810
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might also be fine to explicitly pass `--extra-experimental-features`, as long as you're going to be maintaining it to work with new versions of Nix if it changes how it works.
