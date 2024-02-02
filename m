From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-dist: 0.8.2 -> 0.11.1
Date: Fri, 02 Feb 2024 00:06:31 +0000
Message-ID: <285666.c1922523849@nixpkgs.nixlore.dev>
In-Reply-To: <285666@nixpkgs.nixlore.dev>
References: <285666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285666#issuecomment-1922523849
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that nixpkgs-update does have logic for prereleases, but it doesn't recognize `prerelease`: https://github.com/ryantm/nixpkgs-update/blob/06c801641238b1b57320987337b048c98fa0793d/src/Version.hs#L121

I'm not sure if nixpkgs-update skips prereleases or is this only used for version comparisons, so I'm not sure if adding `prerelease` to the list would prevent this from happening, @ryantm do you have a better idea on what could be done here?
