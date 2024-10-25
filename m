From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: use 1.82.0 binary to bootstrap rustc 1.82.0
Date: Fri, 25 Oct 2024 08:50:03 +0000
Message-ID: <351028.c2437242531@nixpkgs.nixlore.dev>
In-Reply-To: <351028@nixpkgs.nixlore.dev>
References: <351028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351028#issuecomment-2437242531
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW while I'm not listed as a maintainer, that's basically an accident. I'm generally the one who handles rustc upgrades and a lot of other rust stuff.

[Apparently](https://github.com/NixOS/nixpkgs/commit/ba9c71b999b1aa28dd2af6d23359d2db7b5da8ac) in 2017 we were told that we should be using the previous version of rustc, not the current one. @workingjubilee do you know if that's still what we should be preferring in general?
