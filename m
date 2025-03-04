From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.wrapcco: init at 0.1.3
Date: Tue, 04 Mar 2025 21:30:44 +0000
Message-ID: <385673.r2659084674@nixpkgs.nixlore.dev>
In-Reply-To: <385673@nixpkgs.nixlore.dev>
References: <385673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385673#pullrequestreview-2659084674
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello,

Thanks for this first PR against the Nix project, welcome to the nix community !

Here's my feedback:

1. Your PR must contain only 2 commits
  1. One commit to add you as maintainer: `maintainers: add h3cth0r`
  2. One commit for adding the python package: `python312Packages.wrapcko: init at 0.1.3`
  3. Please mind the casing when doing this.
2. It looks like your python module is missing tests. Can you check the other python modules and see if you can enable tests?

Feel free to ping me if you need some help.
