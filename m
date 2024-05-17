From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: set `meta.mainProgram`
Date: Fri, 17 May 2024 14:30:46 +0000
Message-ID: <312448.c2117740174@nixpkgs.nixlore.dev>
In-Reply-To: <312448@nixpkgs.nixlore.dev>
References: <312448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312448#issuecomment-2117740174
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that if we have CLI to run the main program of a package, specifying `fontforge` as the main program in `fontforge` makes sense to me. Sure, in a script the explicit version would be better.
