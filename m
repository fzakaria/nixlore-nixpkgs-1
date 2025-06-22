From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] v4l-utils: 1.24.1 -> 1.30.1 (and thereby drop edid-decode)
Date: Sun, 22 Jun 2025 17:46:41 +0000
Message-ID: <419046.c2994344551@nixpkgs.nixlore.dev>
In-Reply-To: <419046@nixpkgs.nixlore.dev>
References: <419046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419046#issuecomment-2994344551
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look like from the mentioned commit that this is an official replacement to `edid-decode`, sounds like vendor-ing instead. The original package didn't have dependencies, which might be better for packages that need it without v4l2-utils and its dependencies. The question is, what packages are using it (without also depending on v4l2-utils), and what their maintainers prefer?
