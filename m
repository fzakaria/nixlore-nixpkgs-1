From: "div72" <div72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: build from source
Date: Thu, 18 Jul 2024 14:58:52 +0000
Message-ID: <319579.c2236797518@nixpkgs.nixlore.dev>
In-Reply-To: <319579@nixpkgs.nixlore.dev>
References: <319579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319579#issuecomment-2236797518
X-GitHub-Login: div72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While the current implementation works, it'd be nice if we could build signal from source.

aarch64 version is broken/expired now, as it has been 90 days since the last version on Signal-Desktop-Mobian repo.

---

There is a [signal-desktop-from-src](https://git.uninsane.org/colin/nix-files/src/commit/9f26ad40f96b9c431adefae9faffc0aa6346ef0e/pkgs/additional/signal-desktop-from-src) package on the NUR, maybe that could be useful?
