From: "MFlossmann" <MFlossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Thu, 28 Nov 2024 09:42:40 +0000
Message-ID: <359680.c2505674753@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2505674753
X-GitHub-Login: MFlossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue, see [here](https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2269697400).

Currently, hardware encoding doesn't work for nvidia drivers on the nixpkgs derivation. Try forcing software encoding.
