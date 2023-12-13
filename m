From: "JoshVanL" <JoshVanL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: 1.13.3 -> 1.12.7
Date: Wed, 13 Dec 2023 22:12:54 +0000
Message-ID: <274073.c1854780440@nixpkgs.nixlore.dev>
In-Reply-To: <274073@nixpkgs.nixlore.dev>
References: <274073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274073#issuecomment-1854780440
X-GitHub-Login: JoshVanL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres there seems to be a bug in the package update code in that it considers the latest GitHub release by time to be be the latest release by semver.. We obviously want to stay on `v1.13.3` over the previous minor new patch release `v1.12.7`. https://github.com/cert-manager/cert-manager/releases

Please close this pull request, the current `1.13.3` version is correct.
