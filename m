From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.191.7 -> 0.191.9
Date: Wed, 25 Jun 2025 14:20:50 +0000
Message-ID: <419756.c3004972591@nixpkgs.nixlore.dev>
In-Reply-To: <419756@nixpkgs.nixlore.dev>
References: <419756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419756#issuecomment-3004972591
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chances to backport for 25.05?

The recent versions of Zed require the latest version of the Rust compiler, which is not available on 25.05.
So unfortunately, backporting is not possible.
