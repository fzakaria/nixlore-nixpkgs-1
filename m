From: "rinx" <rinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regal: 0.24.0 -> 0.25.0
Date: Fri, 16 Aug 2024 01:29:09 +0000
Message-ID: <334927.r2241612367@nixpkgs.nixlore.dev>
In-Reply-To: <334927@nixpkgs.nixlore.dev>
References: <334927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334927#pullrequestreview-2241612367
X-GitHub-Login: rinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on darwin/arm64. LGTM.

log
```bash
❯ nix build 'github:r-ryantm/nixpkgs/75245a6920bb86fbe7c12d4f2112934f52520e2b#regal' 

❯ ./result/bin/regal version  
Version:    unknown
Go Version: go1.22.5
Platform:   darwin/arm64
Commit:     unknown
Timestamp:  unknown
Hostname:   unknown

❯ ./result/bin/regal --help   
Regal is a linter for Rego, with the goal of making your Rego magnificent!

Usage:
  regal [command]

Available Commands:
  completion      Generate the autocompletion script for the specified shell
  fix             Fix Rego source files
  help            Help about any command
  language-server Run the Regal Language Server
  lint            Lint Rego source files
  parse           Parse Rego source files with Regal enhancements included in output
  version         Print the version of Regal

Flags:
  -h, --help   help for regal

Use "regal [command] --help" for more information about a command.

```

Reviewed-by: rinx <rinx@users.noreply.github.com>
