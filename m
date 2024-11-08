From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.0.8
Date: Fri, 08 Nov 2024 20:53:09 +0000
Message-ID: <354565.r2424901642@nixpkgs.nixlore.dev>
In-Reply-To: <354565@nixpkgs.nixlore.dev>
References: <354565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354565#pullrequestreview-2424901642
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If possible, I think it would be better if it's built from source via `cargo-tauri.hook` — repacking binary artifacts from upstream should only be used for closed-source packages or as a last resort (e.g. exceedingly complicated compilation/circular dependencies/bootstrapping issues)
