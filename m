From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add unrar license and use
Date: Sat, 20 Jul 2024 16:58:50 +0000
Message-ID: <328698.c2241206527@nixpkgs.nixlore.dev>
In-Reply-To: <328698@nixpkgs.nixlore.dev>
References: <328698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328698#issuecomment-2241206527
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks!

BTW, here is the relevant part of the license (the only part that applies to and needs to be included in any derivative software):

```
   2. UnRAR source code may be used in any software to handle
      RAR archives without limitations free of charge, but cannot be
      used to develop RAR (WinRAR) compatible archiver and to
      re-create RAR compression algorithm, which is proprietary.
      Distribution of modified UnRAR source code in separate form
      or as a part of other software is permitted, provided that
      full text of this paragraph, starting from "UnRAR source code"
      words, is included in license, or in documentation if license
      is not available, and in source code comments of resulting package.
```

IANAL, but this doesn't read like it would interfere at all with Hydra.
