From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim-slides: Init at v5.1.3
Date: Sun, 31 Mar 2024 11:51:02 +0000
Message-ID: <275577.rc1545631721@nixpkgs.nixlore.dev>
In-Reply-To: <275577.rc1536659092@nixpkgs.nixlore.dev>
References: <275577@nixpkgs.nixlore.dev> <275577.rc1536659092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275577#discussion_r1545631721
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/failing_tests.nix b/pkgs/applications/video/manim/failing_tests.nix
> @@ -64,6 +64,16 @@
> [...]
> +  # test_ImplicitFunction[/test_implicit_graph] failing with:
> +  # E           AssertionError:
> +  # E           Not equal to tolerance rtol=1e-07, atol=1.01
> +  # E           Frame no -1. You can use --show_diff to visually show the difference.
> +  # E           Mismatched elements: 1185[/633] / 1639680[/1639680] (0.0723[/0.0386]%)
> +  # E           Max absolute difference: 125[/121]
> +  # E           Max relative difference: 6.5[/1]
> +  "test_ImplicitFunction"

Maybe @friedelino might have a idea about these tests (as they are the manim maintainer).
