From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `fahcontrol`
Date: Wed, 22 Nov 2023 10:40:07 +0000
Message-ID: <268675.c1822518637@nixpkgs.nixlore.dev>
In-Reply-To: <268675@nixpkgs.nixlore.dev>
References: <268675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268675#issuecomment-1822518637
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the exact same failure when building `gimp` with python2 extensions.
I found a fix: #269158 that works for me. Please see if that works for you!
