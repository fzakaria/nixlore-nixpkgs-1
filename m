From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocmakelsp: build with meson
Date: Sun, 05 Jan 2025 11:02:03 +0000
Message-ID: <370200.c2571586133@nixpkgs.nixlore.dev>
In-Reply-To: <370200@nixpkgs.nixlore.dev>
References: <370200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370200#issuecomment-2571586133
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break cross-compilation and disables tests. Seems like it could be done just with `installShellCompletion`?
