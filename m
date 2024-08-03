From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustic: rename from rustic-rs
Date: Sat, 03 Aug 2024 08:59:44 +0000
Message-ID: <331757.r2217004128@nixpkgs.nixlore.dev>
In-Reply-To: <331757@nixpkgs.nixlore.dev>
References: <331757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331757#pullrequestreview-2217004128
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're doing two things at once here: Renaming the package and moving it to the `by-name` hierarchy.

That should be two individual commits. I am also not sure whether the `all-packages.nix` change is actually correct, as by-name packages are imported automatically!
