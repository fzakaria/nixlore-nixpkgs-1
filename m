From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix
Date: Sat, 21 Jun 2025 11:38:34 +0000
Message-ID: <418695.c2993536447@nixpkgs.nixlore.dev>
In-Reply-To: <418695@nixpkgs.nixlore.dev>
References: <418695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418695#issuecomment-2993536447
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a regression introduced in some commits between tbb 2021.12.0 and ~2021.13.0~ 2021.13.0-rc1.

The build was good for 2021.12.0 but bad for 2021.13.0-rc1.  Since 2021.13.0-rc1 is one big commit from 2021.12.0 there's no way to bisect.
