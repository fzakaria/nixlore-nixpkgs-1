From: "JGerardoHarlan" <JGerardoHarlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] azure-cli: immutable command index & add extensions
Date: Thu, 25 Apr 2024 17:33:53 +0000
Message-ID: <276695.c2077808909@nixpkgs.nixlore.dev>
In-Reply-To: <276695@nixpkgs.nixlore.dev>
References: <276695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276695#issuecomment-2077808909
X-GitHub-Login: JGerardoHarlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not seeing azure-devops in the extensions - some poking around suggests that's because `query-extension-index.sh` was run with the `--cli-version` flag below `2.30.0`. `az --version` reports 2.58.0 on nixos-unstable (which is how I've found to currently access these changes), Was this done intentionally? Am I just missing something obvious?

 I'm attempting to use universal package artifacts in devops, and this PR was very promising until I realized the devops extension is missing.
