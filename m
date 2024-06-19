From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidpython2: init at 2.1.0
Date: Wed, 19 Jun 2024 23:34:30 +0000
Message-ID: <305753.rc1646755343@nixpkgs.nixlore.dev>
In-Reply-To: <305753.patch.9d942c5b6c92@nixpkgs.nixlore.dev>
References: <305753@nixpkgs.nixlore.dev> <305753.patch.9d942c5b6c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305753#discussion_r1646755343
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solidpython2/default.nix b/pkgs/development/python-modules/solidpython2/default.nix

Project does seem to contain tests, under test directory.
It's a good idea to run them, unfortunately by the look of it they meant to be run on source git repository.

`pythonImportsCheck` can also be used. But it looks like there are some non-python dependencies missing, such as `openscad`, which won't be tested by that.
