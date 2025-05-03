From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] zoom-us: use `buildFHSEnv`, update, `xdg-desktop-portal`, minor improvements
Date: Sat, 03 May 2025 18:32:57 +0000
Message-ID: <397036.c2848750345@nixpkgs.nixlore.dev>
In-Reply-To: <397036@nixpkgs.nixlore.dev>
References: <397036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397036#issuecomment-2848750345
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the Darwin implementation that was present before the drop worked fine. On MacOS, it's not complicated: you just unpack a package and copy `Applications/*` to `$out`.

I can craft something to restore the support, but I'd like to understand what the original motivation for the drop was. Is it that you personally don't want to deal with the complexity of supporting two platforms? Or was something actually broken?
