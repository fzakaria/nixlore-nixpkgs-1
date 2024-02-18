From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 17.2.1 -> 18.0.0
Date: Sun, 18 Feb 2024 11:37:56 +0000
Message-ID: <287492.c1951207845@nixpkgs.nixlore.dev>
In-Reply-To: <287492@nixpkgs.nixlore.dev>
References: <287492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287492#issuecomment-1951207845
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the policy for backporting this?

The nixos option for atuin does not yet provide a way to set `package`, so updating my server side installation for nixos stable with a package from nixos unstable is not _easily_ possible yet... so naturally I'd like to see this backported...
