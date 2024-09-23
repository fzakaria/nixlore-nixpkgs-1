From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nim lockfile generation fails: `SIGBUS: Illegal storage access`
Date: Mon, 23 Sep 2024 21:00:07 +0000
Message-ID: <308593.c2369372923@nixpkgs.nixlore.dev>
In-Reply-To: <308593@nixpkgs.nixlore.dev>
References: <308593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308593#issuecomment-2369372923
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still hit this on aarch64-darwin. Interestingly I also get it with `nimble refresh`. Same things work fine in an `aarch64-linux` VM.
