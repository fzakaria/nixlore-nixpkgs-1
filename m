From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sdl3-image: add option to disable stb and modernize
Date: Mon, 21 Apr 2025 19:28:16 +0000
Message-ID: <400078.c2819327554@nixpkgs.nixlore.dev>
In-Reply-To: <400078@nixpkgs.nixlore.dev>
References: <400078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400078#issuecomment-2819327554
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failure occurs when testing `avif` file which uses `libavif` regardless of platform and this PR does not touch that. This patch is branched off of 2 weeks old `master` and there were some updates for this lib in the meantime, could you check if the failure still occurs after rebase?
