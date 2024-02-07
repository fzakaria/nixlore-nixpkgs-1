From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.survey: 4.5.4 -> 5.2.0
Date: Wed, 07 Feb 2024 20:40:10 +0000
Message-ID: <286877.c1932831726@nixpkgs.nixlore.dev>
In-Reply-To: <286877@nixpkgs.nixlore.dev>
References: <286877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286877#issuecomment-1932831726
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`maestral` is the only reverse dependency of this package in `nixpkgs` and doesn't support the new version yet. I would prefer to hold back this PR until `maestral` is updated (i.e. ideally https://github.com/samschott/maestral/pull/1020 is merged and a new release is made).
