From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] postgresql: Implement automatic extension preloading
Date: Thu, 26 Sep 2024 17:51:03 +0000
Message-ID: <334365.rc1777520286@nixpkgs.nixlore.dev>
In-Reply-To: <334365.rc1777467564@nixpkgs.nixlore.dev>
References: <334365@nixpkgs.nixlore.dev> <334365.rc1777467564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334365#discussion_r1777520286
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -87,6 +87,8 @@ in
>    };
>  
>    passthru = {
> +    shared_preload_library = "vectors.so";

https://docs.pgvecto.rs/getting-started/installation.html

Weirdly enough it is correct (as per docs). I'll add a comment :)
