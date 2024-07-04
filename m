From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Thu, 04 Jul 2024 08:46:55 +0000
Message-ID: <272380.c2208439839@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2208439839
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see any remaining issues with this PR. Everything builds on Linux and Darwin, the update scripts work, with the amount of time I've had I made sure the individual package diffs were as small as possible (to make it easier for maintainers to reason about the derivations) while removing as much maintainer overhead as possible.

The only thing I'm not sure about is the last commit in this PR (gradleUpdateScript phase), so I'd appreciate some opinions on it, and then this can be merged.
