From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Thu, 27 Mar 2025 08:31:10 +0000
Message-ID: <379534.c2757177981@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2757177981
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor I see this in that nixpkgs-review you posted:

`error: writing to file: No space left on device`

`Error: No space left on device : '/Users/runner/runners/2.323.0/_diag/blocks/13cddd55-888a-496c-8745-378e12896358_04a6bb19-1e3a-5c2a-49d9-4f595c30705c.1'`

If you nixpkgs-review all of androidenv, it will (now) download all historical Android images and packages so I am not surprised some are broken... I think this is a different issue than the android-studio-full hashchange on darwin. I usually just check androidenv.test-suite and android-studio-full (which checks androidenv.androidPkgs).
