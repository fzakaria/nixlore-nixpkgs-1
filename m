From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 12:12:49 +0000
Message-ID: <415695.c2962449986@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962449986
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Obviously we can just get rid of the unmaintained browsers, but that isn't a good solution without upsetting its existing users.

Why can't we just set `meta.insecure = true` for all unmaintained browsers, and wait for any issues to come in? That wouldn't drop them immediately, but it would at least let users know it isn't a good idea to use the package anymore (if at all someone is still using such a browser heavily/seriously, I doubt it).
