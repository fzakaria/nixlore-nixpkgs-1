From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add zapzap application
Date: Sun, 19 Nov 2023 17:27:21 +0000
Message-ID: <268513.r1738688466@nixpkgs.nixlore.dev>
In-Reply-To: <268513@nixpkgs.nixlore.dev>
References: <268513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268513#pullrequestreview-1738688466
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the contribution, but you definitely didn't follow the [contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) at all. Besides the specified changes, consider the following:
- Commits should follow the naming convention specified on the contributing guidelines
- Adding a new maintainer should be in a single commit
- The package addition should be in a single commit
- Please consider adding the package to `pkgs/by-name` instead of the current directory - see [info](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md)
