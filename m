From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Wed, 09 Oct 2024 08:33:08 +0000
Message-ID: <344216.c2401688533@nixpkgs.nixlore.dev>
In-Reply-To: <344216@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#issuecomment-2401688533
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [#344216 (comment)](https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1781965008) really needs to be added as tests, because those `wrapped` and `type` attributes aren't needed and actually break it 😅. `lib/tests/modules.sh` would be a good entry-point for testing that.

Is it breaking? I ran those tests that you gave me and they where all fine. I'll run the other ones `lib/tests/modules.sh`  as well. Shouldn't those run with CI because all jobs passed as well?

EDIT: Just ran `nix-build lib/tests/release.nix` which seems to run the `lib/tests/modules.sh` in turn. Just exited with `tests ok`
