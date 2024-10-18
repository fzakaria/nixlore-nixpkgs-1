From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: 25.3.2.13 -> 25.3.2.15, erlang_26: 26.2.5.1 -> 26.2.5.4, erlang_27: 27.0.1 -> 27.1.2
Date: Fri, 18 Oct 2024 14:52:32 +0000
Message-ID: <349428.rc1806638989@nixpkgs.nixlore.dev>
In-Reply-To: <349428@nixpkgs.nixlore.dev>
References: <349428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349428#discussion_r1806638989
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -5,7 +5,7 @@
>  , wxGTK32
>  , buildPackages
>  , stdenv
> -, ex_docSupport ? true
> +, ex_docSupport ? false

Supporting `ex_doc` for erlang 27 is more of a pain than it is worth at this point.

The most recent error I keep getting is that I need to define `+fnu` or use a utf8 locale.

I would really like to fix this because having the docs locally is nice. However, fixing the build **every** time is frustrating.
