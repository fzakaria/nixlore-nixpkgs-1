From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: 0.8.7 -> 0.8.8
Date: Wed, 20 Nov 2024 22:15:55 +0000
Message-ID: <357356.c2489647335@nixpkgs.nixlore.dev>
In-Reply-To: <357356@nixpkgs.nixlore.dev>
References: <357356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357356#issuecomment-2489647335
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passed a nixpkgs-review + had toastal approval (who does't have merge rights so I took it upon me to merge). Nice changelog ! 

> Hi all, out of curiosity, is there a technical issue with the aarch64-linux build? 

not all builders are equal. aarch64 and darwin usually perform worse than linux builders. Currently the ofborg eval job is especially slow which is a problem but it's not like that usually.
