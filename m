From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passdetective: init at 1.0.7
Date: Sun, 14 Jan 2024 10:09:13 +0000
Message-ID: <280760.r1820194369@nixpkgs.nixlore.dev>
In-Reply-To: <280760@nixpkgs.nixlore.dev>
References: <280760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280760#pullrequestreview-1820194369
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/280760#issuecomment-1890905966)

- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-280760]$ ./results/passdetective/bin/PassDetective 
__________                     ________           __                  __   __              
\______   \____    ______ ____________ \   ____ _/  |_  ____   ____ _/  |_|__|__  __ ____  
 |     ___/__  \  /  ___//  ___/|    |  \_/ __ \\   __\/ __ \_/ ___\\   __\  |  \/ // __ \ 
 |    |    / __ \_\___ \ \___ \ |    |   \  ___/_|  | \  ___/_  \___ |  | |  |\   /\  ___/_
 |____|   (____  /____  \____  \_______  /\___  /|__|  \___  /\___  /|__| |__| \_/  \___  /
               \/     \/     \/        \/     \/           \/     \/                    \/ 

The "extract" command allows you to automatically extract passwords from shell history change descriptions.
By analyzing the history of shell commands, this tool can identify and extract passwords that were used during
previous commands and display them for further inspection or use.

Usage:
  main.go [flags]
  main.go [command]

Available Commands:
  completion  Generate the autocompletion script for the specified shell
[...]
```

The output for usage is not that nice but it doesn't hurt for now.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
