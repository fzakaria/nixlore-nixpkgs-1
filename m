From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] containerd: 1.7.23 -> 2.0.0
Date: Mon, 18 Nov 2024 09:30:34 +0000
Message-ID: <356618.c2482407345@nixpkgs.nixlore.dev>
In-Reply-To: <356618@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618#issuecomment-2482407345
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I disabled all emulators (https://github.com/orbstack/orbstack/issues/1592), and as expected it fails with this: `bin/gen-manpages: cannot execute binary file: Exec format error`
