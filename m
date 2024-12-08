From: "pstark-code" <pstark-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prusa-slicer 2.8: segfault on startup
Date: Sun, 08 Dec 2024 16:42:37 +0000
Message-ID: <347719.c2526212968@nixpkgs.nixlore.dev>
In-Reply-To: <347719@nixpkgs.nixlore.dev>
References: <347719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347719#issuecomment-2526212968
X-GitHub-Login: pstark-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what mine outputs:
```
[2024-12-08 17:40:13.978332] [0x00007f7da5462e40] [error]   UserAccount: Failed to read token - no datafile found.
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
Segmentation fault (core dumped)
```
