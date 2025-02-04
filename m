From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Tue, 04 Feb 2025 09:18:41 +0000
Message-ID: <302688.c2633313762@nixpkgs.nixlore.dev>
In-Reply-To: <302688@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#issuecomment-2633313762
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is probably here that pass is forcing it's version of git onto PATH. It should suffix PATH instead of prefixing.

Maybe, but this was just an example. There are surely many others. Is it really necessary to fix perhaps hundreds of derivations instead of just rolling back this (in my opinion completely unnecessary) change?
