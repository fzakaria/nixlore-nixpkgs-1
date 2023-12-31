From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: 0.8.2 -> 0.8.4
Date: Sun, 31 Dec 2023 14:48:44 +0000
Message-ID: <277928.c1872966904@nixpkgs.nixlore.dev>
In-Reply-To: <277928@nixpkgs.nixlore.dev>
References: <277928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277928#issuecomment-1872966904
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit out of scope, but I think this should move to fetching by `https://git.meli-email.org/meli/meli/archive/v0.8.4.tar.gz` instead of the slower `fetchgit`.
