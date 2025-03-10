From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {mqttui,millet,mchprs,matrix-conduit,markdown-oxide}: use fetchCargoVendor
Date: Mon, 10 Mar 2025 07:45:52 +0000
Message-ID: <387666.c2709691418@nixpkgs.nixlore.dev>
In-Reply-To: <387666@nixpkgs.nixlore.dev>
References: <387666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387666#issuecomment-2709691418
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like mchprs was broken by the last staging cycle #380680, though I don't understand why.

It builds if you re-add clang to nativeBuildInputs
