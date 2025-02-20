From: "razielgn" <razielgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 20 Feb 2025 16:36:04 +0000
Message-ID: <329213.rc1963955751@nixpkgs.nixlore.dev>
In-Reply-To: <329213.rc1963927944@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.rc1963927944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1963955751
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/openfoam-com.section.md b/doc/packages/openfoam-com.section.md
> @@ -0,0 +1,26 @@
> [...]
> +```nix
> +fooExt = openfoam.mkExtension {
> +  name = "foo";
> +  src = ./test-ext;
> +};
> +```
> +
> +If your extension is an executable, it can be added to `$PATH` as any other executable.

I like your suggestion, I didn't think about it. I'll look into how python's `withExtensions` work in order to replicate such behaviour here.
