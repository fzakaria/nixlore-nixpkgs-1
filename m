From: "coastalwhite" <coastalwhite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.polars: 0.20.15 -> 1.5.0
Date: Sat, 10 Aug 2024 08:41:36 +0000
Message-ID: <329226.c2280365053@nixpkgs.nixlore.dev>
In-Reply-To: <329226@nixpkgs.nixlore.dev>
References: <329226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329226#issuecomment-2280365053
X-GitHub-Login: coastalwhite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Polars should be compiled with rust-nightly, otherwise it will take quite a performance hit. Is there any way to use rust-overlay in nixpkgs?
