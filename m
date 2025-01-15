From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-player: init at unstable-2025-01-14
Date: Wed, 15 Jan 2025 13:39:33 +0000
Message-ID: <373897.r2552780719@nixpkgs.nixlore.dev>
In-Reply-To: <373897@nixpkgs.nixlore.dev>
References: <373897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373897#pullrequestreview-2552780719
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for packaging this package.

This package is not upstreamable in its current form.

Please look at the `cosmic-edit` package that you maintain: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/co/cosmic-edit/package.nix#L32.

It uses the `useFetchCargoVendor = true;` functionality, which makes the `Cargo.lock` file obsolete.

I haven't looked at the source you got it from, but those packages don't seem upstreamable.
