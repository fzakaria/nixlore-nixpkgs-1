From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix `testers.hasPkgConfigModules` version check
Date: Sun, 12 May 2024 13:33:25 +0000
Message-ID: <310535.c2106248850@nixpkgs.nixlore.dev>
In-Reply-To: <310535@nixpkgs.nixlore.dev>
References: <310535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310535#issuecomment-2106248850
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~To clarify, the goal is to handle derivations which do not have a `version` attribute?~~
Edit: re-read the o.g. bug report, issue is simply that `versionCheck` was ignored.
