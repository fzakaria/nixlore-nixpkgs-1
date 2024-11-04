From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libratbag: 0.17 -> 0.18; piper: 0.7 -> 0.8; format with nixfmt
Date: Mon, 04 Nov 2024 01:38:20 +0000
Message-ID: <345782.c2453687809@nixpkgs.nixlore.dev>
In-Reply-To: <345782@nixpkgs.nixlore.dev>
References: <345782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345782#issuecomment-2453687809
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `piper` needs `sevices.ratbagd.enable = true` (which adds `libratbag` to `services.dbus.packages`), so I had to manually override `sevices.ratbagd.package` to use it's updated version in order to test.
