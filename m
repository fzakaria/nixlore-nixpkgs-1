From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Mon, 20 May 2024 21:54:32 +0000
Message-ID: <313173.rc1607329561@nixpkgs.nixlore.dev>
In-Reply-To: <313173.rc1607063982@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev> <313173.rc1607063982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#discussion_r1607329561
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17180,7 +17180,7 @@ with pkgs;
>    };
>  
>    inherit (beam.interpreters)
> -    erlang erlang_27-rc3 erlang_26 erlang_25 erlang_24
> +    erlang erlang_27 erlang_26 erlang_25 erlang_24

Okay, I see my confusion now. In my brain, `erlang: erlang_27-rc3 -> erlang_27` is saying "replace erlang_27-rc3 with erlang_27" which implies I am adding the alias for `erlang_27-rc3` in the same commit (because it was replaced). You want it in a separate one (which is why I was thinking you meant `latestVersion`). Sorry, this is genuinely confusing to me.
