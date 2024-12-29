From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: 0.20.0 -> 0.22.3; voicevox-engine: 0.20.0 -> 0.22.2; voicevox-core: 0.15.4 -> 0.15.7
Date: Sun, 29 Dec 2024 23:45:13 +0000
Message-ID: <367083.c2564869095@nixpkgs.nixlore.dev>
In-Reply-To: <367083@nixpkgs.nixlore.dev>
References: <367083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367083#issuecomment-2564869095
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to disable some tests: it was some minor floating-point imprecision issue, not sure why it only showed up now.

This was most probably caused by the `triron` issue as it broke a lot of other packages as well. Everything seems to be working fine, though.

> it is unfortunate that I just updated everything :/

Yeah, we posted at the same time.
