From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Format `nixfmt` command prominently
Date: Mon, 20 Jan 2025 21:02:16 +0000
Message-ID: <373939.c2603224763@nixpkgs.nixlore.dev>
In-Reply-To: <373939@nixpkgs.nixlore.dev>
References: <373939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373939#issuecomment-2603224763
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Soon we'll do a treewide reformat of all files, after which it'll be possible to run `treefmt` in pre-commit hooks and `nixfmt`-on-save in editors, without having to worry about formatting previously-unformatted files.
