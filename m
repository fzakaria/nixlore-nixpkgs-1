From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: unbreak on darwin
Date: Tue, 17 Jun 2025 12:40:59 +0000
Message-ID: <417500.c2980224093@nixpkgs.nixlore.dev>
In-Reply-To: <417500@nixpkgs.nixlore.dev>
References: <417500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417500#issuecomment-2980224093
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess would be that `nano` itself updated it's bundled `gnulib` version and that is not very compatible with `darwin` and format hardening.
