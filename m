From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] [Backport release-25.05] electron{-source,-bin,-chromedriver}: updates
Date: Tue, 15 Jul 2025 08:24:22 +0000
Message-ID: <424286.c3072640075@nixpkgs.nixlore.dev>
In-Reply-To: <424286@nixpkgs.nixlore.dev>
References: <424286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424286#issuecomment-3072640075
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`electron-bin` failure is related to https://github.com/electron/electron/issues/47716. Probably better to wait for upstream to fix their releases. Related https://github.com/NixOS/nixpkgs/pull/425329.
