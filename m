From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sonarr
Date: Sat, 30 Nov 2024 23:39:00 +0000
Message-ID: <360592.c2509478318@nixpkgs.nixlore.dev>
In-Reply-To: <360592@nixpkgs.nixlore.dev>
References: <360592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360592#issuecomment-2509478318
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, i tried just replacing them with `8.x` but it seems that build scripts expect `6.x`

looking in upstream i am under the impression this _can_ build with `8.x` but maybe some sort of build time config switch is required

i didn't investigate further than that
