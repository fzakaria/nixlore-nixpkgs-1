From: "heraldofsolace" <heraldofsolace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Electron apps don't launch: Cannot find target for triple amdgcn
Date: Sat, 21 Sep 2024 06:42:23 +0000
Message-ID: <340196.c2365030017@nixpkgs.nixlore.dev>
In-Reply-To: <340196@nixpkgs.nixlore.dev>
References: <340196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340196#issuecomment-2365030017
X-GitHub-Login: heraldofsolace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue with cage:

```
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
```

Followed by a seg fault
