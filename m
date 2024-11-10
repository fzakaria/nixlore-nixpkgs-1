From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-browser: init at 0.3.1
Date: Sun, 10 Nov 2024 09:07:08 +0000
Message-ID: <348387.c2466650030@nixpkgs.nixlore.dev>
In-Reply-To: <348387@nixpkgs.nixlore.dev>
References: <348387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348387#issuecomment-2466650030
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package builds for me, tho on run-time i still get:

```
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
[1]    1672486 segmentation fault (core dumped)  results/restic-browser/bin/restic-browser --help
```
