From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: Add mingw32 support
Date: Sat, 13 Jan 2024 02:03:52 +0000
Message-ID: <274540.c1890250318@nixpkgs.nixlore.dev>
In-Reply-To: <274540@nixpkgs.nixlore.dev>
References: <274540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274540#issuecomment-1890250318
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be a separate PR to avoid `staging`, but someone should clean up this file using `lib.{with,enable}Feature{,As}`.
