From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywebview: build fix for tests
Date: Thu, 07 Nov 2024 17:06:00 +0000
Message-ID: <353833.c2462783202@nixpkgs.nixlore.dev>
In-Reply-To: <353833@nixpkgs.nixlore.dev>
References: <353833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353833#issuecomment-2462783202
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a quick test by depending on `jellyfin-mpv-shim` from this PR, build and playback works. Now it's https://github.com/jellyfin/jellyfin-mpv-shim/issues/422 upstream that I'm hitting.
