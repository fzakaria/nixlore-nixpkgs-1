From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam: create package sets for multiple versions and minimal variants
Date: Wed, 01 Jan 2025 16:41:46 +0000
Message-ID: <367959.c2567073765@nixpkgs.nixlore.dev>
In-Reply-To: <367959@nixpkgs.nixlore.dev>
References: <367959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367959#issuecomment-2567073765
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. I've been continuing to think about these and have some other ideas that I'd like feedback on for future improvements. For this PR, we can proceed as-is.

Should we encourage the use of these new package sets (`beam27Packages`) for specific erlang versions instead of the alternatives (e.g. `beam.packages.erlang_27`). This would align with other package sets in nixpkgs, such as python312Packages.

Should we create similar package sets for elixir? e.g. `elixir117Packages`
If so, we could move some packages under the elixir set, such as `mixRelease`. So we could have `elixir117Packages.mixRelease` which would avoid some of the extending/overriding necessary.

Is `beam27Packages.elixir117Packages.mixRelease` too awkward? Or an improvement? :)
