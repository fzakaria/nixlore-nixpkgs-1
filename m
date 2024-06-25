From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solidpython2: init at 2.1.0
Date: Tue, 25 Jun 2024 15:19:47 +0000
Message-ID: <305753.rc1653031203@nixpkgs.nixlore.dev>
In-Reply-To: <305753.rc1646755343@nixpkgs.nixlore.dev>
References: <305753@nixpkgs.nixlore.dev> <305753.rc1646755343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305753#discussion_r1653031203
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solidpython2/default.nix b/pkgs/development/python-modules/solidpython2/default.nix

There is some functionality in `solidpython2` that requires `openscad`, like rendering stls.
However in general you don't need to have `openscad` to use `solidpython2` and generate OpenSCAD code. Although you will need `openscad` to generate usable artifacts from that code.
In my case I dont have `openscad` from nixpkgs installed in my system, in order to process the output of SolidPython I use one of the development snapshots available in https://openscad.org/downloads.html
So I would say that it isn't necessary to add `openscad` as a dependency of the library itself, but let me know if you consider otherwise
