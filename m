From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {SDL1, SDL_compat}: migrate to by-name
Date: Wed, 04 Sep 2024 07:03:04 +0000
Message-ID: <339311.c2328073964@nixpkgs.nixlore.dev>
In-Reply-To: <339311@nixpkgs.nixlore.dev>
References: <339311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339311#issuecomment-2328073964
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’d rather drop SDL1 in favour of the compatibility library than refactor it.

I don't have any real numbers to back this up and my info is at least a year old, but there were problems in the past with `SDL_compat` breaking applications when swapping it in for SDL1. I don't know how big a problem it is and I appreciate that that number will continue to go down but for now, I am very much in favour of retaining both. That being said, we should absolutely try migrating as many as possible to `SDL_compat`.
