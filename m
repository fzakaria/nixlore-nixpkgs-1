From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Fri, 06 Sep 2024 16:05:38 +0000
Message-ID: <340125.c2334379106@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#issuecomment-2334379106
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`osu-lazer-bin` may have issues when a newer version gets released, see https://docs.velopack.io/packaging/operating-systems/linux#updating.
Even though we're unpacking their AppImage, I'm a little worried the updater will ask try to replace something in /nix/store which will fail, and the user won't be able to open the app.

@thiagokokada @stepbrobd Do you think we should hold this package back until there's a new release to test the updater, or should we risk the potential breakage and merge it?

Best would testing the updater now but I'm not sure how to do that when there are no newer releases.
