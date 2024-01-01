From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: curl with `http3Support` enabled
Date: Mon, 01 Jan 2024 01:32:28 +0000
Message-ID: <277778.c1873092016@nixpkgs.nixlore.dev>
In-Reply-To: <277778@nixpkgs.nixlore.dev>
References: <277778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277778#issuecomment-1873092016
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that is good to know -- thanks! 

I haven't run into cases where a user had to also swap out a dependency for an option to work. Should we add an assert in the `curl` derivation to produce a meaningful error in this case?
