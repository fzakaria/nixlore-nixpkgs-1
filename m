From: "chiroptical" <chiroptical@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: 25.3.2.13 -> 25.3.2.15, erlang_26: 26.2.5.1 -> 26.2.5.4, erlang_27: 27.0.1 -> 27.1.2
Date: Fri, 18 Oct 2024 16:29:53 +0000
Message-ID: <349428.rc1806756529@nixpkgs.nixlore.dev>
In-Reply-To: <349428.patch.60d00382ce03@nixpkgs.nixlore.dev>
References: <349428@nixpkgs.nixlore.dev> <349428.patch.60d00382ce03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349428#discussion_r1806756529
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -98,6 +98,8 @@ stdenv.mkDerivation ({
>  
>    inherit src version;
>  
> +  LANG = "C.UTF-8";
> +

Without this `ex_doc` behaves very strangely. I don't see any issue with setting this always?
