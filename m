From: "rpodcast" <rpodcast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: init at 2024.11.0-116
Date: Sat, 09 Nov 2024 03:09:01 +0000
Message-ID: <345140.c2466011282@nixpkgs.nixlore.dev>
In-Reply-To: <345140@nixpkgs.nixlore.dev>
References: <345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345140#issuecomment-2466011282
X-GitHub-Login: rpodcast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shriv I was able to install `positron-bin` using your flake above without a problem. However it was not able to find any R interpreter which is odd. I ran the flake with `nix develop` and the shell can discover the R installation without a problem, however positron was not able to find any installation of R.
