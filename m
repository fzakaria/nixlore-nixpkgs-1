From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wagtail: 5.1.3 -> 5.2.2
Date: Tue, 19 Dec 2023 08:37:52 +0000
Message-ID: <273359.c1862335188@nixpkgs.nixlore.dev>
In-Reply-To: <273359@nixpkgs.nixlore.dev>
References: <273359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273359#issuecomment-1862335188
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem actually comes from building `wagtail`, but it only appears when building the `wagtail-localize` package (I have no idea why). :thinking: 

[This PR](https://github.com/NixOS/nixpkgs/pull/275356) should fix the problem.
