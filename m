From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-server-fetch: init at 2025.3.28
Date: Tue, 08 Apr 2025 23:01:36 +0000
Message-ID: <397217.c2787831855@nixpkgs.nixlore.dev>
In-Reply-To: <397217@nixpkgs.nixlore.dev>
References: <397217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397217#issuecomment-2787831855
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nobbele strange, is that happening immediately on load? Does the `--help` command crash too? What platform is this?

```
$ nix run github:josh/nixpkgs/init-mcp-server-fetch#python312Packages.mcp-server-fetch -- --help
usage: mcp-server-fetch [-h] [--user-agent USER_AGENT] [--ignore-robots-txt]

give a model the ability to make web requests

options:
  -h, --help            show this help message and exit
  --user-agent USER_AGENT
                        Custom User-Agent string
  --ignore-robots-txt   Ignore robots.txt restrictions
```

Thanks for helping smoke test this btw
