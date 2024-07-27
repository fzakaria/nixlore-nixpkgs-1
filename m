From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update juniper
Date: Sat, 27 Jul 2024 18:40:27 +0000
Message-ID: <330420.rc1694002290@nixpkgs.nixlore.dev>
In-Reply-To: <330420.patch.0305851dbc79@nixpkgs.nixlore.dev>
References: <330420@nixpkgs.nixlore.dev> <330420.patch.0305851dbc79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330420#discussion_r1694002290
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/juniper/default.nix b/pkgs/development/compilers/juniper/default.nix
> @@ -1,42 +1,34 @@
> [...]
>    meta = with lib; {
>      description = "Functional reactive programming language for programming Arduino";
> -    mainProgram = "juniper";
>      longDescription = ''
> -      Juniper targets Arduino and supports many features typical of functional programming languages, including algebraic data types, tuples, records,
> -      pattern matching, immutable data structures, parametric polymorphic functions, and anonymous functions (lambdas).
> -      Some imperative programming concepts are also present in Juniper, such as for, while and do while loops, the ability to mark variables as mutable, and mutable references.
> +      The purpose of Juniper is to provide a functional reactive programming platform for designing Arduino projects. FRP's high-level approach to timing-based events fits naturally with Arduino, with which programming almost entirely revolves around reacting to realtime events. Juniper transpiles to Arduino C++, which is then compiled to an Arduino executable.

Break this lines in 80-char limit
