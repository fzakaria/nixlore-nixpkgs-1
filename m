From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixpkgs-check-by-name: make all github-driven checks locally reproducible
Date: Sun, 12 Nov 2023 03:59:40 +0000
Message-ID: <266937.c1806993859@nixpkgs.nixlore.dev>
In-Reply-To: <266937@nixpkgs.nixlore.dev>
References: <266937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266937#issuecomment-1806993859
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With latest push, using https://github.com/NixOS/nixpkgs/pull/266956 as an example:

```
$ pkgs/test/nixpkgs-check-by-name/workflows/check-by-name/reproduce.sh \
  c705dccf910d66f8f9ca10ba130e8dcd6a2e6063 \
  85f1ba3e51676fa8cc604a3d863d729026a6b8eb \
  09da534bcec2169b6408c4bdea98ce271efb5487
/git/work/pr/by-name/legible/nixpkgs-for-tooling-binaries
Fetching pre-built nixpkgs-check-by-name from channel  at revision 85f1ba3e51676fa8cc604a3d863d729026a6b8eb
/nix/store/y78kdkj80p8d6h84bkvkilshjqhzgyv0-nixpkgs-check-by-name
Checking whether the check succeeds on the base branch
Validated successfully
Checking whether the check would succeed after merging this pull request
Validated successfully
| Nixpkgs version | Check result |
| --- | --- |
| Latest base commit | :heavy_check_mark: |
| After merging this PR | :heavy_check_mark: |

The check succeeds on both the base branch and after merging this PR
### Details
- nixpkgs-check-by-name tool binaries:
  - Channel:
  - Tooling binaries built at nixpkgs commit: [85f1ba3e51676fa8cc604a3d863d729026a6b8eb](https://github.com//commit/85f1ba3e51676fa8cc604a3d863d729026a6b8eb)
  - Store path: `/nix/store/y78kdkj80p8d6h84bkvkilshjqhzgyv0-nixpkgs-check-by-name`
- Tested Nixpkgs:
  - Base branch:
  - Latest base branch commit: [c705dccf910d66f8f9ca10ba130e8dcd6a2e6063](https://github.com//commit/c705dccf910d66f8f9ca10ba130e8dcd6a2e6063)
  - Latest PR commit: [](https://github.com//commit/)
  - Merge commit: [09da534bcec2169b6408c4bdea98ce271efb5487](https://github.com//commit/09da534bcec2169b6408c4bdea98ce271efb5487)
