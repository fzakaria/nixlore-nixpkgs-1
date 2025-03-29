From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Sat, 29 Mar 2025 21:17:44 +0000
Message-ID: <379534.c2764246392@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2764246392
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alapshin No problem, appreciate it! As I've been learning more nixpkgs things, especially codebases like this one, I've been trying to go back and make the practices used better when I discover a more reliable way. I still want to be able to replace things like the prepackaged NDK and cmake with things we build, that may be up next. There's little reason we should be fully satisfied with using prebuilds from Google, if we can just do it ourselves.
