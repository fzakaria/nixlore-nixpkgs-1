From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-replay-source: 1.6.12 -> 1.6.13
Date: Tue, 02 Jan 2024 14:55:31 +0000
Message-ID: <277670.r1800548359@nixpkgs.nixlore.dev>
In-Reply-To: <277670@nixpkgs.nixlore.dev>
References: <277670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277670#pullrequestreview-1800548359
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This fix the build of the currently broken package.

@pschmitt I'm to merge this PR instead of #277396 because this one uses the proper derivation name so OfBorg has been triggered.

Result of `nixpkgs-review pr 277670` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- obs-studio-plugins.obs-replay-source

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
