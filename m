From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 3.1 -> 4.0.1
Date: Sun, 19 Jan 2025 13:22:27 +0000
Message-ID: <357342.c2600859680@nixpkgs.nixlore.dev>
In-Reply-To: <357342@nixpkgs.nixlore.dev>
References: <357342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357342#issuecomment-2600859680
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`4.0` Has no incompatible changes compared to `3.1` (/cc @skvadrik to keep me honest).

The only change is a bunch of warnings that were enabled by default. And at a glance the warnings look legitimate and don't seem to report build failures.

Do you see the build failures in` nixpkgs` (or anywhere else)? Which attributes are unhappy?
