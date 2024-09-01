From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: Add mainProgram
Date: Sun, 01 Sep 2024 02:34:00 +0000
Message-ID: <338694.c2323131989@nixpkgs.nixlore.dev>
In-Reply-To: <338694@nixpkgs.nixlore.dev>
References: <338694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338694#issuecomment-2323131989
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The purpose of `nix-index` is to create a database for `nix-locate` to query.

I recognize this, but there are prebuilt nix indexes (which would remove the need to install `nix-index`), and there are also programs that depend on having a nix index but don't need nix-locate (such as `comma`).
