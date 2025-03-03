From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: default to 30
Date: Mon, 03 Mar 2025 03:37:30 +0000
Message-ID: <386348.c2693201564@nixpkgs.nixlore.dev>
In-Reply-To: <386348@nixpkgs.nixlore.dev>
References: <386348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386348#issuecomment-2693201564
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test succeeds on my machine: `nix build -Lv --include nixpkgs=$PWD --file . emacs.tests.emacs-daemon`.
