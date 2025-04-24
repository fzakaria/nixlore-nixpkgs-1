From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: CAGE
Date: Thu, 24 Apr 2025 21:40:03 +0000
Message-ID: <401332.c2828921530@nixpkgs.nixlore.dev>
In-Reply-To: <401332@nixpkgs.nixlore.dev>
References: <401332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401332#issuecomment-2828921530
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it is something to do with my regreet config, but Ive tried everything, removing it completly works and will build, but isnt desired. If I comment everything out but ```programs.regreet.enable = true``` it still fails to build with the same eror
