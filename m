From: "clement-roblot" <clement-roblot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.todoist-api-python: 2.1.7 -> 3.1.0
Date: Sun, 18 May 2025 07:48:04 +0000
Message-ID: <407865.c2888836307@nixpkgs.nixlore.dev>
In-Reply-To: <407865@nixpkgs.nixlore.dev>
References: <407865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407865#issuecomment-2888836307
X-GitHub-Login: clement-roblot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Home Assistant is using [2.1.7 ](https://github.com/home-assistant/core/blob/2025.5.2/homeassistant/components/todoist/manifest.json#L9) for now.

Ha, good point, lets not break home assistant :sweat_smile:.

So I suppose I can close this PR then? Also how could I have checked that dependency, is there some "nix magic" to find those dependencies?
