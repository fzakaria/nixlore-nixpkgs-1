From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: fix module-roc-sink explicity specifying sender packet encoding
Date: Mon, 24 Jun 2024 12:08:52 +0000
Message-ID: <322151.c2186427404@nixpkgs.nixlore.dev>
In-Reply-To: <322151@nixpkgs.nixlore.dev>
References: <322151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322151#issuecomment-2186427404
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I'm trying to understand if this should target `staging-next`. It's a fix for hydra builds. You have [just re-targeted a PR from staging to staging-next](https://github.com/NixOS/nixpkgs/pull/322021#issuecomment-2186372509). So I wonder if this is the same case. It seemed so because this is fixing `pipewire` at master.

Let me know if I should re-target this to `staging`.

CC @K900
