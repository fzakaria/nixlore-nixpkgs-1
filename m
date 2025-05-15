From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] electron_33-bin: mark as insecure because it's EOL, electron-source.electron_33: remove as it's EOL
Date: Thu, 15 May 2025 08:41:45 +0000
Message-ID: <406422.c2883039536@nixpkgs.nixlore.dev>
In-Reply-To: <406422@nixpkgs.nixlore.dev>
References: <406422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406422#issuecomment-2883039536
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/406425 merged we're now building 4 electron versions from source for nixos-24.11. We want to build a maximum of 3 versions from source. I'd like to get this PR merged rather sooner than later and handle the linked PRs with version bumps as a follow up.
