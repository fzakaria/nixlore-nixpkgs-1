From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-i18n on Darwin
Date: Wed, 13 Nov 2024 01:09:17 +0000
Message-ID: <355537.c2472077163@nixpkgs.nixlore.dev>
In-Reply-To: <355537@nixpkgs.nixlore.dev>
References: <355537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355537#issuecomment-2472077163
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was broken by the Clang 16 update last year. I opened https://github.com/NixOS/nixpkgs/pull/355565 to fix.
