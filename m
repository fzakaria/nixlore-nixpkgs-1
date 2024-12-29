From: "Marlinc" <Marlinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] aw-qt: fix build
Date: Sun, 29 Dec 2024 15:05:16 +0000
Message-ID: <368560.c2564752150@nixpkgs.nixlore.dev>
In-Reply-To: <368560@nixpkgs.nixlore.dev>
References: <368560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368560#issuecomment-2564752150
X-GitHub-Login: Marlinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed because https://github.com/NixOS/nixpkgs/commit/f16215f428e024deb1ea0976771b4f3ff40de175 was backported to 24.11. Currently builds fail because `setuptools` is not provided as dependency
