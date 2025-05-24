From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] darwin: drop broken/unused miscellanea
Date: Sat, 24 May 2025 07:46:32 +0000
Message-ID: <400406.c2906571589@nixpkgs.nixlore.dev>
In-Reply-To: <400406@nixpkgs.nixlore.dev>
References: <400406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400406#issuecomment-2906571589
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Our Tauri support never used this, so I don’t see how it could have broken anything.

No for example building Tauri app in the normal way uses set file in `cargo-tauri build` uses SetFile under the hood for bundling dmgs.
