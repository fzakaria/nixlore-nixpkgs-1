From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-instrument: build using GHC 9.4
Date: Wed, 11 Jun 2025 14:19:29 +0000
Message-ID: <413234.c2963032854@nixpkgs.nixlore.dev>
In-Reply-To: <413234@nixpkgs.nixlore.dev>
References: <413234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413234#issuecomment-2963032854
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see `elm-format` was already moved. I also see that https://github.com/stoeffel/elmi-to-json/issues/48 hasn’t moved at all, so maybe it’d be worth considering dropping `elmi-to-json` if possible…?
