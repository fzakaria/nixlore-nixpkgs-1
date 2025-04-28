From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.SynExtend: fix build
Date: Mon, 28 Apr 2025 12:04:18 +0000
Message-ID: <401696.c2835023340@nixpkgs.nixlore.dev>
In-Reply-To: <401696@nixpkgs.nixlore.dev>
References: <401696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401696#issuecomment-2835023340
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it was a race condition. I rebuilt it 3 times, with parallel building disabled, and it works every time. fortran dep was not even needed.
