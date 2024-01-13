From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sat, 13 Jan 2024 03:11:09 +0000
Message-ID: <276050.rc1451131516@nixpkgs.nixlore.dev>
In-Reply-To: <276050.rc1449036015@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev> <276050.rc1449036015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#discussion_r1451131516
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/update.py b/pkgs/development/compilers/flutter/update.py
> @@ -0,0 +1,359 @@
> [...]
> +        text=None
> +    )
> +
> +    stderr = ""
> +    while True:
> +        line = process.stderr.readline()
> +        if not line:
> +            break

True
Though I ended up just using `text=True`
