From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neocmakelsp: build with meson
Date: Mon, 06 Jan 2025 10:12:32 +0000
Message-ID: <370200.c2572790151@nixpkgs.nixlore.dev>
In-Reply-To: <370200@nixpkgs.nixlore.dev>
References: <370200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370200#issuecomment-2572790151
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to break cross-compilation and disables tests. Seems like it could be done just with `installShellCompletion`?

`cargoCheckHook` can solve this problem, but the code looks more messy. I will use `installShellCompletion` in next pull request
