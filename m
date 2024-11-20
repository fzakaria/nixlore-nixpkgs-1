From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Wed, 20 Nov 2024 22:48:13 +0000
Message-ID: <352277.c2489690701@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2489690701
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak Alright, updated to not stop on first success so we can gleam more information from the build logs about potential dependencies / errors. Changed regex match to ignore some folders to keep us from having to skip check phase on more plugins so they are limited to skipping vim plugins with optional lua modules.
