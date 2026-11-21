From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: `lib.nixpkgs.mkPkgs`
Date: Sat, 21 Nov 2026 15:45:38 +0000
Message-ID: <345459.c7065122135@nixpkgs.nixlore.dev>
In-Reply-To: <345459@nixpkgs.nixlore.dev>
References: <345459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345459#issuecomment-7065122135
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will need a rebase once https://github.com/NixOS/nixpkgs/pull/324614 lands.

After all these years I haven't figured out whether `mkOverride` means *make* or *mark* override, but the latter makes more sense. I think I'll rename `nixpkgs.mkPkgs` to `nixpkgs.configure`, because it's the function that configures the package set.
