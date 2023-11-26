From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonlander: Update num-bigint to fix build
Date: Sun, 26 Nov 2023 10:44:26 +0000
Message-ID: <269934.r1749320980@nixpkgs.nixlore.dev>
In-Reply-To: <269934@nixpkgs.nixlore.dev>
References: <269934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269934#pullrequestreview-1749320980
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds but segfaults on launch and I don't have time now to debug that. Maybe we should remove this package altogether because it looks like it's been abandoned upstream.

```
[azahi@eonwe:~/.cache/nixpkgs-review/pr-269934]$ ./results/moonlander/bin/moonlander
[INFO  moonlander] Moonlander 0.1.0
[INFO  moonlander] Using configuration file "/home/azahi/.config/moonlander/moonlander.toml"
[INFO  moonlander] Opening new tab about:moonlander
Segmentation fault (core dumped)
```
