From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: enable updateScript & inherit meta
Date: Mon, 05 Aug 2024 20:42:40 +0000
Message-ID: <328708.c2269883297@nixpkgs.nixlore.dev>
In-Reply-To: <328708@nixpkgs.nixlore.dev>
References: <328708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328708#issuecomment-2269883297
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixfmt` makes this look like a bigger pr, but there are only 2 substantive changes. In addition to  `passthru.updateScript`, I've added `inherit meta` to the buildFhsEnv step just so that search.nixos.org looks nicer.
