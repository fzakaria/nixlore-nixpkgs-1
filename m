From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron-fiddle: 0.36.6 -> 0.36.6-unstable-2025-07-17, bump electron
Date: Tue, 22 Jul 2025 11:38:32 +0000
Message-ID: <402588.c3102346849@nixpkgs.nixlore.dev>
In-Reply-To: <402588@nixpkgs.nixlore.dev>
References: <402588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402588#issuecomment-3102346849
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream did bump their electron version to 36 recently, but no release yet. https://github.com/electron/fiddle/pull/1713

EDIT: Motivation: `electron-fiddle` is the last package preventing us from dropping EOL `electron_33-bin` from nixpkgs.
