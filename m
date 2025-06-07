From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modemmanager: 1.22.0 -> 1.24.0 / libmbim: 1.30.0 -> 1.32.0
Date: Sat, 07 Jun 2025 11:31:32 +0000
Message-ID: <414699.c2952380832@nixpkgs.nixlore.dev>
In-Reply-To: <414699@nixpkgs.nixlore.dev>
References: <414699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414699#issuecomment-2952380832
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

It is generally okay to include tightly bound components in a single PR but they should still be [separate commits](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions). (The libmbim commit should come first so that `modemmanager` builds on both commits.)

Additionally, since this causes a mass rebuild, it should [target the `staging` branch](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions).

I skimmed the [libmbim upstream diff](https://gitlab.freedesktop.org/mobile-broadband/libmbim/-/compare/1.30.0...1.32.0) and it looks okay, so does the [modemmanager's one](https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/compare/1.22.0...1.24.0), though I skimmed it even more briefly.
