From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] nextcloud31: init at 31.0.2
Date: Sat, 22 Mar 2025 23:41:31 +0000
Message-ID: <392066.c2745917237@nixpkgs.nixlore.dev>
In-Reply-To: <392066@nixpkgs.nixlore.dev>
References: <392066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392066#issuecomment-2745917237
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`phpPackages.*` are failing with hash mismatch error.
Bisected to https://github.com/NixOS/nixpkgs/pull/391058.
