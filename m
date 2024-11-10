From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlivePackages.xetex: force XeTeX to use fontconfig on Darwin
Date: Sun, 10 Nov 2024 22:17:11 +0000
Message-ID: <354963.c2466957897@nixpkgs.nixlore.dev>
In-Reply-To: <354963@nixpkgs.nixlore.dev>
References: <354963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354963#issuecomment-2466957897
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems acceptable as a workaround, though I wonder if there’s a macOS‐native way we could point it at the fonts instead?

Probably, there isn't one. We might have better chance convincing xetex project to support doing double lookups.
