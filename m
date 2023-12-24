From: "chapa" <chapa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flake: allow specifying the lib argument to nixosSystem
Date: Sun, 24 Dec 2023 13:32:43 +0000
Message-ID: <273942.c1868518340@nixpkgs.nixlore.dev>
In-Reply-To: <273942@nixpkgs.nixlore.dev>
References: <273942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273942#issuecomment-1868518340
X-GitHub-Login: chapa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came across this issue too.

@roberth you are saying that configs shouldn't rely on the possibility of passing a `lib` argument to `nixosSystem`, which I tend to agree on the principle. How users can know whether they can or shouldn't rely on arguments of `nixpkgs.lib` functions (or even rely on functions themselves) ? Is there a documentation somewhere that I'm missing ?
