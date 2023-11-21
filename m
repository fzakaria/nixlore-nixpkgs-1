From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] optipng: 0.7.7 -> 0.7.8
Date: Tue, 21 Nov 2023 18:21:32 +0000
Message-ID: <268930.c1821432560@nixpkgs.nixlore.dev>
In-Reply-To: <268930@nixpkgs.nixlore.dev>
References: <268930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268930#issuecomment-1821432560
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the override that was present to use `libpng12`, this should be go to go.
