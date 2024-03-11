From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Mon, 11 Mar 2024 05:23:32 +0000
Message-ID: <290808.c1987655323@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1987655323
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pcasaretto I'd personally rather wait and see whether corretto could be build by us entirely instead of providing binary builds. While the "corretto" docs say that aarch64 is unsupported, aarch64 macos builds are actually [provided](https://github.com/corretto/corretto-11/releases). My impression from previously working with the corretto code base is that some of the docs are not up to date - corretto is a fork but the docs sometimes still assume jdk.

I'm think now that I could try to build myself with `--system x86_64-darwin` (which I wasn't aware of). I hope I find some time to do this.
