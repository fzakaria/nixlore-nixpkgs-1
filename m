From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unused occurence of stdenv (and other) arguments
Date: Sun, 14 Jul 2024 00:14:46 +0000
Message-ID: <324767.c2227145656@nixpkgs.nixlore.dev>
In-Reply-To: <324767@nixpkgs.nixlore.dev>
References: <324767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324767#issuecomment-2227145656
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to https://github.com/NixOS/nixpkgs/blob/c8427f5017070086009c975f30b7a487e73502c0/pkgs/development/python-modules/pillow/generic.nix#L12 the default.nix needs stdenv.
