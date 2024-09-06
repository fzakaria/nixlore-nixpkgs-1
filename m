From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Fri, 06 Sep 2024 18:49:05 +0000
Message-ID: <340125.c2334633268@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#issuecomment-2334633268
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we wrap the program and set `OSU_EXTERNAL_UPDATE_PROVIDER` to some string to disable osu! autoupdate?

Reference: https://github.com/ppy/osu/blob/04d133832f5d4d245392f51c3e71bfc818d655d4/osu.Desktop/OsuGameDesktop.cs#L98-L106

Edit: Instead of wrapping the program, patching the desktop file would be a better approach: `OSU_EXTERNAL_UPDATE_PROVIDER=1 osu!`
