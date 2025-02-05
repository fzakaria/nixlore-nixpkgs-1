From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-tweaks: init at 0.1.3
Date: Wed, 05 Feb 2025 09:05:38 +0000
Message-ID: <379419.r2595041475@nixpkgs.nixlore.dev>
In-Reply-To: <379419@nixpkgs.nixlore.dev>
References: <379419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379419#pullrequestreview-2595041475
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same remarks as in #379412:
- Why not naming this package just `cosmic-tweaks`?
- Hardcode the path to the binary and don't use `meta.mainProgram`
