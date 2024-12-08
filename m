From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.bk7231tools: init at 2.0.2
Date: Sun, 08 Dec 2024 23:09:45 +0000
Message-ID: <363371.rc1875074906@nixpkgs.nixlore.dev>
In-Reply-To: <363371@nixpkgs.nixlore.dev>
References: <363371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363371#discussion_r1875074906
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bk/bk7231tools/package.nix b/pkgs/by-name/bk/bk7231tools/package.nix

You may want to use the `python-packages` packageset ([pkgs/development/python-modules](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/python-modules)) instead of `by-name`. This will allow you to call stuff like `pyserial` directly from the function inputs, and allow a single package expression to be compiled using multiple Python versions.
