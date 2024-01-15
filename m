From: "cotswold66" <cotswold66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: run wrappers as correct user
Date: Mon, 15 Jan 2024 19:32:26 +0000
Message-ID: <281187.c1892682843@nixpkgs.nixlore.dev>
In-Reply-To: <281187@nixpkgs.nixlore.dev>
References: <281187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281187#issuecomment-1892682843
X-GitHub-Login: cotswold66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi

I applied the patch but it did not work. Couldn't get my b2 credentials
from the sops-nix secrets file. Anyway, I reverted back to master and
restic-<name> now works as expected. I have no idea why it is working today
and not yesterday. I feel like I may have done something wrong yesterday!
Maybe I needed to reboot or something even though I thought I had!

Anyway, I appreciate your support and sorry for wasting your time. If for
some reason this reverts to not working again I will follow up.

Best regards

John
--
John Lord
Tel: +1 512 550 4917

On Mon, Jan 15, 2024 at 11:42 AM ajs124 ***@***.***> wrote:

> Description of changes
>
> Closes #280947 <https://github.com/NixOS/nixpkgs/issues/280947>
>
> Only ran the test so far, which only runs backups as root.
> Can you check if this works for you @cotswold66
> <https://github.com/cotswold66>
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
>       <https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests>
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
>    - Tested basic functionality of all binary files (usually in
>    ./result/bin/)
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
>   https://github.com/NixOS/nixpkgs/pull/281187
> Commit Summary
>
>    - 19715eb
>    <https://github.com/NixOS/nixpkgs/pull/281187/commits/19715eb18e82feb8f1b7bf512926e32d0913450f>
>    nixos/restic: run wrappers as correct user
>
> File Changes
>
> (1 file <https://github.com/NixOS/nixpkgs/pull/281187/files>)
>
>    - *M* nixos/modules/services/backup/restic.nix
>    <https://github.com/NixOS/nixpkgs/pull/281187/files#diff-60425e884c8d22815ecefadb60a2b1efdb50ec134701f236ee5a2f561b528ed4>
>    (10)
>
> Patch Links:
>
>    - https://github.com/NixOS/nixpkgs/pull/281187.patch
>    - https://github.com/NixOS/nixpkgs/pull/281187.diff
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/281187>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ALTNBCU6BNXRVS7CLRIE2Z3YOVS6VAVCNFSM6AAAAABB3T52NWVHI2DSMVQWIX3LMV43ASLTON2WKOZSGA4DENBVHA3TSNA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
