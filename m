From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Fri, 24 May 2024 10:09:02 +0000
Message-ID: <313173.c2129157989@nixpkgs.nixlore.dev>
In-Reply-To: <313173@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#issuecomment-2129157989
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like erlang 27 depends on erlang 26 inside beam_packages.nix:
> 
> https://github.com/NixOS/nixpkgs/blob/86e62b8133807f3d12836348c6e29e8e4169bcbd/pkgs/top-level/beam-packages.nix#L49
> 
> Is this intentional?

Likely not. Good catch.
