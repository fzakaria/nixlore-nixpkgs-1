From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mission-planner 1.3.80 -> 1.3.82
Date: Wed, 02 Oct 2024 21:06:40 +0000
Message-ID: <346000.c2389697525@nixpkgs.nixlore.dev>
In-Reply-To: <346000@nixpkgs.nixlore.dev>
References: <346000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346000#issuecomment-2389697525
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Congrats on your first PR! It's very nicely done. Couple of small nitpicks:

1) Please reformat the commits to use the format `package-name: ...`. Essentially just add the colon, otherwise its fine

2) While you're here, itd be awesome if you can run `nixfmt` on this source file. First enter the provided devshell using `nix-shell` or `nix develop`, then run `nixfmt <path/to/file.nix`
