From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/top-level/stage.nix: add crossStdenv
Date: Sun, 25 May 2025 05:30:22 +0000
Message-ID: <410056.c2907620626@nixpkgs.nixlore.dev>
In-Reply-To: <410056@nixpkgs.nixlore.dev>
References: <410056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410056#issuecomment-2907620626
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to reiterate that things being called "cross" today is entirely tech debt and should be gotten rid of. I would really like @NixOS/stdenv to help out @cloudripper who has taken on my GCC repackaging, so we can get rid of that entirely. I would feel more comfortable doing this sort of change after that, because we'd be working atop a better foundation.
