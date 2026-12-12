From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.datatypes: 1.6.2 -> 1.6.3
Date: Sat, 12 Dec 2026 14:13:32 +0000
Message-ID: <601167.r6313277640@nixpkgs.nixlore.dev>
In-Reply-To: <601167@nixpkgs.nixlore.dev>
References: <601167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601167#pullrequestreview-6313277640
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- Changelog
  https://github.com/pr0m1th3as/datatypes/releases/tag/release-1.6.3
- License still matches the upstream license.
- The package builds on `x86_64-linux`.
  ```shell
  nix-build -A octavePackages.datatypes https://github.com/r-ryantm/nixpkgs/archive/012531888ad6b93df9e32f264b42d2527b6a4454.tar.gz
  ```
- The library works:
  - Created a shell with `octavePackages.datatypes`:
    ```nix
    pkgs.octave.withPackages(ps: [ ps.datatypes ])
    ```
  - Test library:
    https://github.com/user-attachments/assets/960e35ab-01cf-42e7-8864-e6e31f416046

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
