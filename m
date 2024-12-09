From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] util-linux: 2.39.4 -> 2.40.2
Date: Mon, 09 Dec 2024 20:53:55 +0000
Message-ID: <333467.c2529425015@nixpkgs.nixlore.dev>
In-Reply-To: <333467@nixpkgs.nixlore.dev>
References: <333467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333467#issuecomment-2529425015
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ  Please rebase this PR and make these changes:

- Add `"--with-tmpfilesdir=${placeholder "out"}/lib/tmpfiles.d"` in configureFlags
- Add https://github.com/util-linux/util-linux/pull/3013 as a patch
- util-linux has moved to pkgs/by-name since this PR was made.

If you are too busy, let me know and I'll make a new PR.
