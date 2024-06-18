From: "gfaster" <gfaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add Intel VTune
Date: Tue, 18 Jun 2024 00:26:44 +0000
Message-ID: <307132.c2174679234@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132#issuecomment-2174679234
X-GitHub-Login: gfaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing this out and I kept getting a crash with the message `No GSettings schemas are installed` - To the best of my knowledge that means `wrapGAppsHook` should be added to `nativeBuildInputs` (at least according to [this](https://discourse.nixos.org/t/custom-gsettings-schema-being-ignored-in-xdg-data-dirs/3449))
