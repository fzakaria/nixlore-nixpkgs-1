From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from PCRE to PCRE2
Date: Sun, 23 Aug 2026 21:01:26 +0000
Message-ID: <356387.c5388439345@nixpkgs.nixlore.dev>
In-Reply-To: <356387@nixpkgs.nixlore.dev>
References: <356387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356387#issuecomment-5388439345
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `collada-dom` and `kodi`, since they each depend on the `pcre-cpp` derivation, which is just a different instantiation of the pcre package.

Edit: `collada-dom` doesn't actually depend on `pcre-cpp` (it is a fallback; the resulting nix closure doesn't actually include pcre). `kodi 21.3-Omega` does depend on pcre but git master doesn't, so hopefully they release a new version in time for NixOS 26.11.
