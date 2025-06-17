From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: unbreak on darwin
Date: Tue, 17 Jun 2025 11:52:56 +0000
Message-ID: <417500.c2980078739@nixpkgs.nixlore.dev>
In-Reply-To: <417500@nixpkgs.nixlore.dev>
References: <417500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417500#issuecomment-2980078739
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://fossies.org/diffs/gettext/0.23_vs_0.23.1/gettext-tools/gnulib-lib/openat-die.c-diff.html

This is probably fixing the issue. As a workaround, `hardeningDisable` should be turned on unconditionally.
