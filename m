From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iwe: Add iwe, markdown writing assistant and lsp
Date: Mon, 10 Feb 2025 10:57:39 +0000
Message-ID: <380863.c2647636564@nixpkgs.nixlore.dev>
In-Reply-To: <380863@nixpkgs.nixlore.dev>
References: <380863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380863#issuecomment-2647636564
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll comment anyways, to make your next PR require few changes:
- if you create the package via `by-name`, you don't need an entry in `all-packages.nix`
- a new package added to nixpkgs needs to have a maintainer if I remember correctly, feel free to just add yourself in that case
- familiarize yourself with https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md a bit, e.g. your commit messages would have needed to be changed to align with the commit conventions.
