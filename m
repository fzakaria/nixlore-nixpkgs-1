From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] govulncheck: Use latest go
Date: Mon, 24 Feb 2025 13:12:08 +0000
Message-ID: <384736.c2678379431@nixpkgs.nixlore.dev>
In-Reply-To: <384736@nixpkgs.nixlore.dev>
References: <384736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384736#issuecomment-2678379431
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past we've done it in all-packages but now that we're using pkgs/by-name I guess the preference is to do so inside the `package.nix` definition.

I think for this specific case it'd be best to add it to `all-packages` right next to the other go stuff (search for `DEVELOPMENT / GO`) that'd be easier to keep updated alongside go overall in nixpkgs.

maybe with a comment above it like `# update to latest buildGoModule` or `# update in tandem with go (where possible) to maintain scanning compatibility` ?
