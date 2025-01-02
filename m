From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_14: fix build
Date: Thu, 02 Jan 2025 09:02:01 +0000
Message-ID: <368091.c2567454204@nixpkgs.nixlore.dev>
In-Reply-To: <368091@nixpkgs.nixlore.dev>
References: <368091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368091#issuecomment-2567454204
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, I had this issue as well with Nix 2.24.10, and running `nix-store --delete` on all of `postgresql_14`'s output paths, and then building with `--substituters ""'` resulted in a successful build for me.
