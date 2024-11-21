From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jedi: 0.19.1-unstable-2024-10-17 -> 0.19.2
Date: Thu, 21 Nov 2024 11:27:05 +0000
Message-ID: <355947.c2490860590@nixpkgs.nixlore.dev>
In-Reply-To: <355947@nixpkgs.nixlore.dev>
References: <355947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355947#issuecomment-2490860590
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Do you think this PR is still needed? I originally created it to update from 0.19.1 to 0.19.2 because 0.19.2 adds support for Python 3.13, but then bf586e1e6318c18d414b10740ee18c464f238c84 (that you committed) was merged via #354627, which already included Python 3.13 support. The new upstream diff seems to be just the release itself: https://github.com/davidhalter/jedi/compare/30adf43a8929ade8a9e0abee6921a5043c962215...v0.19.2.
