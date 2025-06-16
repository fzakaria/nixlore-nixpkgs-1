From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Nixos render docs split pages
Date: Mon, 16 Jun 2025 13:01:42 +0000
Message-ID: <409083.rc2149957428@nixpkgs.nixlore.dev>
In-Reply-To: <409083.patch.565084641bf8@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev> <409083.patch.565084641bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083#discussion_r2149957428
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_redirects.py
> @@ -42,122 +48,76 @@ def test_identifier_added(self):
> [...]
>          after = self.setup_test(
>              sources={"foo.md": "# Foo Prime {#foo-prime}\n## Bar {#bar}"},
>              raw_redirects={"foo-prime": ["foo.html#foo-prime", "foo.html#foo"], "bar": ["foo.html#bar"]},
> +            tmp_path=self.tmp_path
>          )
> -        self.run_test(after)
> -
> -    def test_leaf_identifier_moved_to_different_file(self):

Why are these tests removed? There seems to be no equivalent replacement.
