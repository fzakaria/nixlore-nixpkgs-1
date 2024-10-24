From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_bin: version 1.11 pkg mode not working
Date: Thu, 24 Oct 2024 21:23:37 +0000
Message-ID: <350590.c2436362173@nixpkgs.nixlore.dev>
In-Reply-To: <350590@nixpkgs.nixlore.dev>
References: <350590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350590#issuecomment-2436362173
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this kind of thing can happen when you have preexisting stuff in `~/.julia` (or some environment variables like `JULIA_DEPOT_PATH`, `JULIA_PROJECT`, etc.)
