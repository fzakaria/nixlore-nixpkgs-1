From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/meta: add platform constraints algebra
Date: Sun, 13 Oct 2024 14:24:56 +0000
Message-ID: <348238.c2409000254@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238#issuecomment-2409000254
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm far from an expert in interpreting these stats but the [eval perf report](https://github.com/NixOS/nixpkgs/pull/348238/checks?check_run_id=31465324439) appears to show a slight increase in function activity and thunks but a slight decrease in GC heap size?

Anyhow, that's with the functionality not really in use by any packages yet. Real-world testing would likely prove to be difficult to realise. Perhaps we could migrate a critical mass of packages via automation somehow and extrapolate the effect.
