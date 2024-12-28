From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: allegro5 on x86_64-darwin (upstream; fix submitted)
Date: Sat, 28 Dec 2024 19:14:24 +0000
Message-ID: <365936.c2564408239@nixpkgs.nixlore.dev>
In-Reply-To: <365936@nixpkgs.nixlore.dev>
References: <365936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365936#issuecomment-2564408239
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has merged the fix, and it will be included in Allegro 5.2.10.1. Also, 5.2.10.0 is building successfully on macOS again anyway, since the default `darwinMinVersion` in Nixpkgs has been bumped to 11.3, meaning the incorrect comparisons don't actually matter anymore.
