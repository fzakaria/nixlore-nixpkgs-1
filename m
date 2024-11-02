From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: Fix cross build for FreeBSD
Date: Sat, 02 Nov 2024 09:07:05 +0000
Message-ID: <339909.c2452928835@nixpkgs.nixlore.dev>
In-Reply-To: <339909@nixpkgs.nixlore.dev>
References: <339909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339909#issuecomment-2452928835
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that one is only needed for firefox and a few other packages doing cross-language LTO. I'll deal with it when I come to it and I currently have no way of testing.
