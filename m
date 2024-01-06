From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iroh: 0.11 -> 0.12
Date: Sat, 06 Jan 2024 19:06:02 +0000
Message-ID: <276099.c1879788940@nixpkgs.nixlore.dev>
In-Reply-To: <276099@nixpkgs.nixlore.dev>
References: <276099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276099#issuecomment-1879788940
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@crimeminister I forgot that you're not allowed to import from derivation so the `lockFile = "${src}/Cargo.lock"` I recommended is not allowed. You can remedy this by copying and commiting the whole `Cargo.lock` file here (this is what other people are doing) or you can wait until the root issue is fixed in the next version of iroh and go back to specifying `cargoHash` (I submitted this PR https://github.com/n0-computer/iroh/pull/1932).
