From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wxGTK32: 3.2.3 -> 3.2.4
Date: Thu, 16 Nov 2023 01:07:29 +0000
Message-ID: <266945.c1813553789@nixpkgs.nixlore.dev>
In-Reply-To: <266945@nixpkgs.nixlore.dev>
References: <266945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266945#issuecomment-1813553789
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, i just confirmed this resolves an issue i've been having with `kicad-unstable` on sway (wayland) where my GPU would double its power usage rendering an EGL canvas even if the window is hidden

so if anyone wants to review or merge this PR, please do!
