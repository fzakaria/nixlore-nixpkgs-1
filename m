From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The default java version in nixpkgs is EOL and insecure.
Date: Sat, 03 Feb 2024 20:33:32 +0000
Message-ID: <280901.c1925448796@nixpkgs.nixlore.dev>
In-Reply-To: <280901@nixpkgs.nixlore.dev>
References: <280901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280901#issuecomment-1925448796
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #273811 was already there and has probably been posted multiple times on https://matrix.to/#/#review-requests:nixos.org, I guess no one is confident enough to merge the PR...

This probably doesn't solve the issue because I am almost sure that our JDK21 derivation is also out of date.

OpenJDK project publishes a new fix release AFAIK every 3 months for all supported JDK versions, that generally includes bug fixes (and especially concerning, security fixes), so if JDK21 was not updated in the last 3 months it is still probably insecure.
