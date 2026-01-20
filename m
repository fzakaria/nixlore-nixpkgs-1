From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cook-cli: init at 0.7.1
Date: Tue, 20 Jan 2026 23:30:39 +0000
Message-ID: <280610.c3775433110@nixpkgs.nixlore.dev>
In-Reply-To: <280610@nixpkgs.nixlore.dev>
References: <280610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280610#issuecomment-3775433110
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a file that help to easily rename a package without breaking change

1. rename `cook-cli` to `cookcli` (`pname` and folder name)
2. add the alias to this file https://github.com/NixOS/nixpkgs/blob/017cbabf6c2b07b22205c3addadcbc9f68493aea/pkgs/top-level/aliases.nix
