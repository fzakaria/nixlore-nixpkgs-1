From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ultralytics: 8.3.92 -> 8.3.94
Date: Fri, 21 Mar 2025 21:08:40 +0000
Message-ID: <391884.c2744452054@nixpkgs.nixlore.dev>
In-Reply-To: <391884@nixpkgs.nixlore.dev>
References: <391884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391884#issuecomment-2744452054
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think that lap package is missing in the nixpkgs.
`test_track_stream` test should have been disabled. i wonder why it didnt raise an error in the `x86-64_linux`. I can open another PR that disabled that test.
