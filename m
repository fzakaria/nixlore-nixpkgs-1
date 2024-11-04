From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty
Date: Mon, 04 Nov 2024 07:07:27 +0000
Message-ID: <353489.c2453953359@nixpkgs.nixlore.dev>
In-Reply-To: <353489@nixpkgs.nixlore.dev>
References: <353489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353489#issuecomment-2453953359
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has to be built with `sandbox=false` on darwin, or some more tests should be commented out.
