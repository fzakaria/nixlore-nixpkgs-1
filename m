From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ocamlPackages.ppxlib_0.30.0_=E2=86=92_0.31.?= =?utf-8?q?0?=
Date: Fri, 26 Jan 2024 13:08:50 +0000
Message-ID: <283987.c1912044112@nixpkgs.nixlore.dev>
In-Reply-To: <283987@nixpkgs.nixlore.dev>
References: <283987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283987#issuecomment-1912044112
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What should we do regarding `vcaml`?

I was hoping you would have a solution! I'm a complete newb to ocaml and it's ecosystem. For `vcaml` I get:

       last 10 log lines:
       > Error: The functor application is ill-typed.
       >        These arguments:
       >          $S1 Open_on_rhs_intf ()
       >        do not match these parameters:
       >          functor (X : Base__Applicative_intf.For_let_syntax) (Intf : ...)
       >          (Impl : Intf.S) -> ...
       >        1. Module $S1 matches the expected module type Base__Applicative_intf.For_let_syntax
       >        2. Module Open_on_rhs_intf matches the expected module type
       >        3. The functor was expected to be applicative at this position

Also for `ppx_cstubs`

       last 10 log lines:
       > File "src/internal/ppxc__script_real.ml", line 171, characters 26-43:
       > 171 | module C_content_phase0 = C_content_make ()
       >                                 ^^^^^^^^^^^^^^^^^
       > Error: The functor was expected to be applicative at this position

My aim is to get `timedesc` packaged (in order to package another application), but that requires `ppxlib` to be updated first.
