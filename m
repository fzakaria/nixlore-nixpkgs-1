From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [24.05 backport] nodejs changes
Date: Mon, 02 Sep 2024 07:30:12 +0000
Message-ID: <336570.c2324013094@nixpkgs.nixlore.dev>
In-Reply-To: <336570@nixpkgs.nixlore.dev>
References: <336570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336570#issuecomment-2324013094
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I guess the NINJA env change was a red herring and I fell for it

Yes, I was a bit confused by this as well and was half-expecting other ninja-related changes 😅

>Would it be an option to just backport the bumps and bugfixes (if any?)

Perhaps we shouldn’t backport https://github.com/NixOS/nixpkgs/pull/336570/commits/4b90b5edfda9d6efa29539d230f163d10e26a992 since it is a non-trivial change to the Node.js build process (i.e. using an emulator instead of building for multiple platforms)? Otherwise the commits in this PR look good to me.
