From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.btrfsutil: fix build
Date: Mon, 24 Feb 2025 08:33:24 +0000
Message-ID: <384585.c2677728178@nixpkgs.nixlore.dev>
In-Reply-To: <384585@nixpkgs.nixlore.dev>
References: <384585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384585#issuecomment-2677728178
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think patching the file is in this case more appropriate than running the autoconf `./configure` script.

Are there any problems stopping you from running the autoconf script, by e.g. adding `autoreconfHook`?
