From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update note under `buildDotnetModule` to reflect actual behaviour
Date: Tue, 25 Jun 2024 19:18:13 +0000
Message-ID: <322184.c2189795911@nixpkgs.nixlore.dev>
In-Reply-To: <322184@nixpkgs.nixlore.dev>
References: <322184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322184#issuecomment-2189795911
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `nugetDeps = ./deps.nix` and make `deps.nix` an empty file, `fetch-deps` will work, and will write to the correct location.

Perhaps this would be better advice for the docs?
