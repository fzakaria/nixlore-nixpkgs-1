From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zellij: 0.41.1 -> 0.41.2
Date: Tue, 19 Nov 2024 14:36:14 +0000
Message-ID: <357261.c2485892117@nixpkgs.nixlore.dev>
In-Reply-To: <357261@nixpkgs.nixlore.dev>
References: <357261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357261#issuecomment-2485892117
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can also just set `buildNoDefaultFeatures = true;` and then explicitly set the features we want with `buildFeatures = [ ... ];`.
