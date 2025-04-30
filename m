From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kew: 3.1.2 -> 3.2.0, linux audio fix
Date: Wed, 30 Apr 2025 09:38:10 +0000
Message-ID: <401236.r2806474458@nixpkgs.nixlore.dev>
In-Reply-To: <401236@nixpkgs.nixlore.dev>
References: <401236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401236#pullrequestreview-2806474458
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works on pipewire (with pulse and alsa compat) :)

It would be good to patch out the use of `uname` in the Makefile, it breaks cross builds: https://github.com/ravachol/kew/blob/v3.2.0/Makefile#L12-L14
I can take care of that in another PR. EDIT: done in #403223

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
