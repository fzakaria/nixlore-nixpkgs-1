From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_openlp_2.4.6_=E2=86=92_3.1.1?=
Date: Sun, 26 May 2024 15:58:00 +0000
Message-ID: <312624.c2132269865@nixpkgs.nixlore.dev>
In-Reply-To: <312624@nixpkgs.nixlore.dev>
References: <312624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312624#issuecomment-2132269865
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a [working package](https://github.com/NixOS/nixpkgs/commit/ec520d1b55555d8ff936fe8ddf7ea890807f0fe5) for 3.1.2 now.

@matj1: Can I add you as a second maintainer? When there is anything nontrivial I can jump in, but I simply won't notice version updates or runtime breakages, if noone creates an issue.

**Edit:** If you are willing, please create a pull request *'maintainers: add matj1'* against my branch https://github.com/jorsn/nixpkgs/tree/openlp, where you add yourself to the global maintainer list and to the package (in `pkgs/applications/misc/openlp/lib.nix`) as described in the [manual](https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers).
