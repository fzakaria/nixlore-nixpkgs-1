From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colstr: init at 1.0.0
Date: Wed, 27 Dec 2023 17:32:44 +0000
Message-ID: <276491.rc1437170445@nixpkgs.nixlore.dev>
In-Reply-To: <276491.rc1436153020@nixpkgs.nixlore.dev>
References: <276491@nixpkgs.nixlore.dev> <276491.rc1436153020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276491#discussion_r1437170445
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colstr/package.nix b/pkgs/by-name/co/colstr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "wonder";
> +    repo = "colstr";
> +    rev = version;
> +    hash = "sha256-0V2S/yYu5L7qxkT4Zf18x9+cHoPMztFmgSywpxF8QqA=";
> +  };
> +
> +  nativeBuildInputs = [ gcc ];
> +  buildPhase = ''

Hmm I suppose it's fine as-is. [`perseus`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/math/perseus/default.nix) was the only other package I could find that has a g++ buildPhase
