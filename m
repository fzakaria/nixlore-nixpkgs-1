From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: missing map view
Date: Mon, 28 Apr 2025 17:19:32 +0000
Message-ID: <402543.c2835949519@nixpkgs.nixlore.dev>
In-Reply-To: <402543@nixpkgs.nixlore.dev>
References: <402543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402543#issuecomment-2835949519
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Though looking at `rg '#include' result-dev`, I believe the `libsoup-2.4` in `Requires` should not be necessary, it should go to `Requires.private` as it should only be needed when linking statically. If this change is made, the propagation should not be necessary.
