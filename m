From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-media-player: qtwebengine-5.15.18 does not build on aarch64-darwin
Date: Thu, 27 Mar 2025 12:20:41 +0000
Message-ID: <392290.c2757844248@nixpkgs.nixlore.dev>
In-Reply-To: <392290@nixpkgs.nixlore.dev>
References: <392290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392290#issuecomment-2757844248
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,
thanks for the issue. 
This seems to be caused by build errors with qtwebengine, maybe it was fixed by: https://github.com/NixOS/nixpkgs/pull/383990 ?

could you check this by running `nix shell nixpkgs/master#jellyfin-media-player` ?
