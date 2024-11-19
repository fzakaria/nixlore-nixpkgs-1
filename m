From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zellij: 0.41.1 -> 0.41.2
Date: Tue, 19 Nov 2024 14:38:59 +0000
Message-ID: <357261.c2485899503@nixpkgs.nixlore.dev>
In-Reply-To: <357261@nixpkgs.nixlore.dev>
References: <357261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357261#issuecomment-2485899503
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you can also just set `buildNoDefaultFeatures = true;` and then explicitly set the features we want with `buildFeatures = [ ... ];`.

I initially thought about doing this but then realized that it would force us to check whether upstream adds new default features.
It would definitely be possible for us to forget to update `buildFeatures` accordingly.
This is less likely to "silently fail" IMO.
