From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Tue, 19 Aug 2025 20:03:21 +0000
Message-ID: <415184.r3133630715@nixpkgs.nixlore.dev>
In-Reply-To: <415184@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#pullrequestreview-3133630715
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2286165184:

Yeah I'm not sure how to build SnapPy without the GUI but these changes might sort of solve the problem. The idea being that if you want to run the SnapPy GUI and have the documentation work you install `pkgs.snappy-topology`, and if you just want to have the `pkgs.python3Packages.snappy` to import into, e.g. Sage, then you don't end up with the documentation in your shell closure.

Not sure if this way of going about things is okay.
Maybe someone with more experience can say.
