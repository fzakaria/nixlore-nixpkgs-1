From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veridian: init at 0-unstable-2024-12-25
Date: Thu, 27 Feb 2025 19:27:35 +0000
Message-ID: <382957.c2688910584@nixpkgs.nixlore.dev>
In-Reply-To: <382957@nixpkgs.nixlore.dev>
References: <382957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382957#issuecomment-2688910584
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great to hear.
Btw, why not use the nixpkgs repo directly?
You have to have it somewhere on your system if you have opened this PR: just `cd` into your local clone of nixpkgs and run `nix-build -A veridian`. No need to use `<nixpkgs>`.
