From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Docs: highlight structure vision
Date: Thu, 19 Sep 2024 09:31:39 +0000
Message-ID: <342978.rc1766502787@nixpkgs.nixlore.dev>
In-Reply-To: <342978.patch.5271060e28d2@nixpkgs.nixlore.dev>
References: <342978@nixpkgs.nixlore.dev> <342978.patch.5271060e28d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342978#discussion_r1766502787
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -2,10 +2,18 @@
> [...]
> -Going forward, it should only contain [reference](https://nix.dev/contributing/documentation/diataxis#reference) documentation.
> -For tutorials, guides and explanations, contribute to <https://nix.dev/> instead.
> -
> -For documentation only relevant for contributors, use Markdown files and code comments in the source code.
> +> [!IMPORTANT]
> +> We are actively restructuring our documentation to follow the [Diátaxis framework](https://diataxis.fr/)
> +>
> +> Going forward, this folder should only contain **[reference](https://nix.dev/contributing/documentation/diataxis#reference) documentation**.

```suggestion
> Going forward, this directory should **only** contain [reference documentation](https://nix.dev/contributing/documentation/diataxis#reference).
```
