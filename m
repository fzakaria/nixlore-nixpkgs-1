From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Sun, 18 Feb 2024 01:43:41 +0000
Message-ID: <285177.c1950742125@nixpkgs.nixlore.dev>
In-Reply-To: <285177@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#issuecomment-1950742125
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: The `by-name` check is screaming, but I don't think there should be a problem in editing an existing entry in `all-packages.nix`, even if the edit is making the entry into `callPackage ./a/b/c { }`.

If there is a problem, I could just move krita to `by-name` now.

The error message says it's `pkgs.openobserve` that has the issue.
