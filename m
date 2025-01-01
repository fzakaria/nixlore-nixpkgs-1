From: "geodic" <geodic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tabby-terminal: init at 1.0.223
Date: Wed, 01 Jan 2025 17:25:52 +0000
Message-ID: <368048.c2567086224@nixpkgs.nixlore.dev>
In-Reply-To: <368048@nixpkgs.nixlore.dev>
References: <368048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368048#issuecomment-2567086224
X-GitHub-Login: geodic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, I manually create the JSON file. The only difficulty I am having is obtaining the proper hashes for each of the "submodules" (not git) of the app. For context, my script loops through all the "submodules" and creates a Yarn cache for them, sourcing the hash from `pkg-hashes.json`. Updating the hashes will likely require evaluating each `fetchYarnDeps` with an empty hash and obtaining the correct one from the nix-build error log.
