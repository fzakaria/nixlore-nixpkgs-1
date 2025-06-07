From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] telegram-desktop: 5.14.3 -> 5.15.2
Date: Sat, 07 Jun 2025 12:35:18 +0000
Message-ID: <414062.c2952435190@nixpkgs.nixlore.dev>
In-Reply-To: <414062@nixpkgs.nixlore.dev>
References: <414062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414062#issuecomment-2952435190
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since they also did the rename for that platform

Other platforms didn't change binary name. `telegram-desktop` was linux-with-non-hardcoded-path-mode-specific.

> which references mainProgram, which might be a bad thing

This feels natural, that way you don't have to change multiple places
