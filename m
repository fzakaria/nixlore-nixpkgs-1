From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.13 -> 2.2.15
Date: Thu, 29 May 2025 14:55:07 +0000
Message-ID: <378330.c2919660365@nixpkgs.nixlore.dev>
In-Reply-To: <378330@nixpkgs.nixlore.dev>
References: <378330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378330#issuecomment-2919660365
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and tested on unstable. For anyone that gets crashes in multiplayer `-noipv6` should fix it. I get a "double input bug" after updating nixpkgs from 46e634be05ce9dc6d4db8e664515ba10b78151ae to 62b852f6c6742134ade1abdd2a21685fd617a291 if anyone else has the same issue and has time to bisect.
