From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: 120.0.6099.235 -> 126.0.6478.231
Date: Tue, 20 Aug 2024 19:27:24 +0000
Message-ID: <336138.c2299607802@nixpkgs.nixlore.dev>
In-Reply-To: <336138@nixpkgs.nixlore.dev>
References: <336138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336138#issuecomment-2299607802
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't fix eval, there's still `wrapGAppsHook` to be replaced by `wrapGAppsHook3` or `wrapGAppsHook4`.
