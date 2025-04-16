From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geocode-glib: drop, geocode-glib_2: refactor
Date: Wed, 16 Apr 2025 07:26:05 +0000
Message-ID: <399091.c2808644836@nixpkgs.nixlore.dev>
In-Reply-To: <399091@nixpkgs.nixlore.dev>
References: <399091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399091#issuecomment-2808644836
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah damn it! I hate all-packages overrides like that... I'll just rename the `geocode-glib_2` version to `geocode-glib` and remove the libsoup2 one, there is absolutely no reason to keep that anymore. No uses in nixpkgs.
