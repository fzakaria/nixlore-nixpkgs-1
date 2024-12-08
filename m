From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nym: 2024.12-aero -> 2024.13-magura-patched
Date: Sun, 08 Dec 2024 14:01:56 +0000
Message-ID: <358978.r2486994320@nixpkgs.nixlore.dev>
In-Reply-To: <358978@nixpkgs.nixlore.dev>
References: <358978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358978#pullrequestreview-2486994320
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. Add
```nix
changelog = "https://github.com/nymtech/nym/releases/tag/nym-binaries-v${version}";
```
in `meta`

2. You can remove all darwin-related items in `buildInputs`.
