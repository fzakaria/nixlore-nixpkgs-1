From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tensorflow-bin: unbreak
Date: Sat, 10 Aug 2024 11:35:37 +0000
Message-ID: <333568.c2281201593@nixpkgs.nixlore.dev>
In-Reply-To: <333568@nixpkgs.nixlore.dev>
References: <333568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333568#issuecomment-2281201593
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Could you please investigate this. I have fixed it with a substituteInPlace for a single package #331179 . It would be nice haveing a patch so only the tf-keras.api is imported instead of the LazyLoader.
