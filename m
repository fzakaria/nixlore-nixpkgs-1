From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` (or `nixos-rebuild switch`) fails to start kanata when enabling `services.kanata` for the first time, a second run of `nixos-rebuild switch` succeeds
Date: Wed, 05 Jun 2024 06:24:29 +0000
Message-ID: <317282.c2148976963@nixpkgs.nixlore.dev>
In-Reply-To: <317282@nixpkgs.nixlore.dev>
References: <317282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317282#issuecomment-2148976963
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried with a regular kernel and I’m getting the same error. I wasn’t able to reproduce it with a test yet (kanata starts normally in the test 🤔), I’ll need to investigate more. I’m using nixpkgs b3b2b28c1daa04fe2ae47c21bb76fd226eac4ca1 by the way.
