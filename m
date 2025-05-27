From: "markasoftware" <markasoftware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rendering crashing in kdenlive (again)
Date: Tue, 27 May 2025 06:51:31 +0000
Message-ID: <329747.c2911335517@nixpkgs.nixlore.dev>
In-Reply-To: <329747@nixpkgs.nixlore.dev>
References: <329747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329747#issuecomment-2911335517
X-GitHub-Login: markasoftware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the same issue and fix as @ruro -- after upgrading kdenlive and melt, kdenlive saved an old path to `kdenlive_render` in `~/.config/kdenliverc` and removing that line allowed me to render again.
