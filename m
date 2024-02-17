From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.survey: 4.5.4 -> 5.2.4
Date: Sat, 17 Feb 2024 12:05:31 +0000
Message-ID: <289515.c1949999539@nixpkgs.nixlore.dev>
In-Reply-To: <289515@nixpkgs.nixlore.dev>
References: <289515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289515#issuecomment-1949999539
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still same answer as in #286877: `maestral` is the only reverse dependency of this package in `nixpkgs` and doesn't support the new version yet. I would prefer to hold back this PR until `maestral` is updated (i.e. ideally https://github.com/samschott/maestral/pull/1020 is merged and a new release is made).
