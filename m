From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espup: Set passthru.updateScript
Date: Fri, 11 Apr 2025 17:01:25 +0000
Message-ID: <392535.c2797499483@nixpkgs.nixlore.dev>
In-Reply-To: <392535@nixpkgs.nixlore.dev>
References: <392535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392535#issuecomment-2797499483
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitUpdater does not work for Rust packages - `rev-prefix` or not. You always need to update cargoHash, which `gitUpdater` doesn't do.
