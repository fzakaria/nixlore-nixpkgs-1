From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnuradio3_8: remove
Date: Tue, 24 Dec 2024 08:31:20 +0000
Message-ID: <356976.r2521658379@nixpkgs.nixlore.dev>
In-Reply-To: <356976@nixpkgs.nixlore.dev>
References: <356976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356976#pullrequestreview-2521658379
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM -- don't need to add `apple-sdk` as that comes with the stdenv. if you need an sdk other than the default you'd do something like `apple-sdk_15` which would bump the sdk to version 15 rather than 11, the current default for both platforms.
