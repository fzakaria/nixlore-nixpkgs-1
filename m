From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3.pkgs.sphinx: disable flaky test
Date: Mon, 22 Apr 2024 07:00:33 +0000
Message-ID: <302770.c2068631338@nixpkgs.nixlore.dev>
In-Reply-To: <302770@nixpkgs.nixlore.dev>
References: <302770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302770#issuecomment-2068631338
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just got merged and looks like `./maintainers/scripts/check-by-name.sh staging` is [failing](https://github.com/NixOS/nixpkgs/actions/runs/8779705819/job/24088224231?pr=303416).

```
 ./maintainers/scripts/check-by-name.sh staging
       error: attribute 'disabledTestPaths' already defined at /run/user/1001/tmp.fD9R98v6xU/merged/pkgs/development/python-modules/sphinx/default.nix:130:3

       at /run/user/1001/tmp.fD9R98v6xU/merged/pkgs/development/python-modules/sphinx/default.nix:136:3:

          135|
          136|   disabledTestPaths = [
             |   ^
          137|     # flaky test under load:
- Nix evaluation failed for some package in `pkgs/by-name`, see error above
```
