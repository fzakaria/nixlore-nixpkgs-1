From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver-bin: init at 24.0.4
Date: Thu, 16 May 2024 01:18:44 +0000
Message-ID: <311968.c2113730759@nixpkgs.nixlore.dev>
In-Reply-To: <311968@nixpkgs.nixlore.dev>
References: <311968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311968#issuecomment-2113730759
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sure

Gutyina Gergő ***@***.***> schrieb am Mi., 15. Mai 2024,
16:58:

> Description of changes
>
> Package dbeaver is being removed for issues regarding to building from
> source (#311888 <https://github.com/NixOS/nixpkgs/pull/311888>).
>
> Can I add you to the maintainers @jojosch <https://github.com/jojosch>
> @mkg20001 <https://github.com/mkg20001>?
>
> It's strange that using the nojdk tarballs still runs without adding a
> jdk/jre to build inputs.
> Things done
>
>    - Built on platform(s)
>       - x86_64-linux
>       - aarch64-linux
>       - x86_64-darwin
>       - aarch64-darwin
>    - For non-Linux: Is sandboxing enabled in nix.conf? (See Nix manual
>    <https://nixos.org/manual/nix/stable/command-ref/conf-file.html>)
>       - sandbox = relaxed
>       - sandbox = true
>    - Tested, as applicable:
>       - NixOS test(s)
>       <https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests>
>       (look inside nixos/tests
>       <https://github.com/NixOS/nixpkgs/blob/master/nixos/tests>)
>       - and/or package tests
>       <https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests>
>       - or, for functions and "core" functionality, tests in lib/tests
>       <https://github.com/NixOS/nixpkgs/blob/master/lib/tests> or
>       pkgs/test <https://github.com/NixOS/nixpkgs/blob/master/pkgs/test>
>       - made sure NixOS tests are linked
>       <https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking>
>       to the relevant packages
>    - Tested compilation of all packages that depend on this change using nix-shell
>    -p nixpkgs-review --run "nixpkgs-review rev HEAD". Note: all changes
>    have to be committed, also see nixpkgs-review usage
>    <https://github.com/Mic92/nixpkgs-review#usage>
>    - Tested basic functionality of all binary files *on x86_64-linux*
>    (usually in ./result/bin/)
>    - Tested basic functionality of all binary files *on aarch64-linux*
>    (usually in ./result/bin/)
>    - 24.05 Release Notes
>    <https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md>
>    (or backporting 23.05
>    <https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md>
>    and 23.11
>    <https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md>
>    Release notes)
>       - (Package updates) Added a release notes entry if the change is
>       major or breaking
>       - (Module updates) Added a release notes entry if the change is
>       significant
>       - (Module addition) Added a release notes entry if adding a new
>       NixOS module
>    - Fits CONTRIBUTING.md
>    <https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md>.
>
> ------------------------------
>
> Add a 👍 reaction
> <https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/>
> to pull requests you find important
> <https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc>
> .
> ------------------------------
> You can view, comment on, or merge this pull request online at:
>
>   https://github.com/NixOS/nixpkgs/pull/311968
> Commit Summary
>
>    - fbbe665
>    <https://github.com/NixOS/nixpkgs/pull/311968/commits/fbbe6651a0d5ee6dcf67ad54dfcc05e21ac31bd3>
>    dbeaver-bin: init at 24.0.4
>
> File Changes
>
> (1 file <https://github.com/NixOS/nixpkgs/pull/311968/files>)
>
>    - *A* pkgs/by-name/db/dbeaver-bin/package.nix
>    <https://github.com/NixOS/nixpkgs/pull/311968/files#diff-bfa5cff9d95d180c7d571fef290c51e9d453eb575d276411c55e9f94aff310bf>
>    (54)
>
> Patch Links:
>
>    - https://github.com/NixOS/nixpkgs/pull/311968.patch
>    - https://github.com/NixOS/nixpkgs/pull/311968.diff
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/311968>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AB3AO2O7KXD5ATGM65AAC73ZCNZX3AVCNFSM6AAAAABHYLGGZ2VHI2DSMVQWIX3LMV43ASLTON2WKOZSGI4TQMJWG44TEOA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
