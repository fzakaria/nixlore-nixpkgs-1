From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.{blackdiag,seqdiag,actdiag,nwdiag}: drop nose dependency
Date: Sat, 27 Jul 2024 13:46:30 +0000
Message-ID: <330396.rc1693960771@nixpkgs.nixlore.dev>
In-Reply-To: <330396.patch.1d4fbfc0527e@nixpkgs.nixlore.dev>
References: <330396@nixpkgs.nixlore.dev> <330396.patch.1d4fbfc0527e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330396#discussion_r1693960771
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seqdiag/fix_test_generate.patch b/pkgs/development/python-modules/seqdiag/fix_test_generate.patch
> @@ -0,0 +1,25 @@
> [...]
> +-    mainfunc = seqdiag.command.main
> +-    basepath = os.path.dirname(__file__)
> +-    files = get_diagram_files(basepath)
> +-    options = []
> +-
> +-    for testcase in testcase_generator(basepath, mainfunc, files, options):
> +-        yield testcase
> ++                                                   test_generate_with_separate)

Could you help me understand what this patch is doing? What’s the difference in behaviour here?
