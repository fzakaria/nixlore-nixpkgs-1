From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysaml2: 7.5.0 -> 7.5.2
Date: Fri, 04 Apr 2025 01:42:25 +0000
Message-ID: <381222.c2777354522@nixpkgs.nixlore.dev>
In-Reply-To: <381222@nixpkgs.nixlore.dev>
References: <381222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381222#issuecomment-2777354522
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only clean solution with recent openssl/pycryptography versions seems to be to patch in the PR, but I'm not sure how acceptable this is.
