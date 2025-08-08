From: "abiriadev" <abiriadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-linguist: gem extension build warnings
Date: Fri, 08 Aug 2025 05:04:15 +0000
Message-ID: <425375.c3166587757@nixpkgs.nixlore.dev>
In-Reply-To: <425375@nixpkgs.nixlore.dev>
References: <425375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425375#issuecomment-3166587757
X-GitHub-Login: abiriadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made #431923. @Cryolitia, would you mind trying it out? Seems to work fine on my machine.
```sh
❯ nix run github:abiriadev/nixpkgs/github-linguist-fix-warning#github-linguist -- --help
Linguist v9.1.0
Detect language type and determine language breakdown for a given Git repository.

Usage: linguist <path>
       linguist <path> [--rev REV] [--tree-size] [--breakdown] [--json]
       linguist [--rev REV] [--tree-size] [--breakdown] [--json]
    -b, --breakdown                  Analyze entire repository and display detailed usage statistics
    -j, --json                       Output results as JSON
    -r, --rev REV                    Analyze specific git revision
                                     defaults to HEAD, see gitrevisions(1) for alternatives
    -t, --tree-size=NUMBER           Maximum number of files scanned to detect languages (default: 100000)
    -h, --help
```
