From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voidmap: init at 1.1.5-unstable-2023-09-13
Date: Tue, 02 Apr 2024 13:13:00 +0000
Message-ID: <300804.rc1547856316@nixpkgs.nixlore.dev>
In-Reply-To: <300804.patch.6a9653a9c6bb@nixpkgs.nixlore.dev>
References: <300804@nixpkgs.nixlore.dev> <300804.patch.6a9653a9c6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300804#discussion_r1547856316
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voidmap/package.nix b/pkgs/by-name/vo/voidmap/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "void";
> +    rev = "ab32290632fa9477a7e59b884bdfa69fb4b91906";
> +    hash = "sha256-+P83psu+BYzgC/I/Ul7vrbZ99KIybd410/ycsIY1pGI=";
> +  };
> +
> +  cargoHash = "sha256-3pObVbtvT6rL7JZ3DyTWenVog5WdZno1BcgKt+WelFs=";
> +
> +  doCheck = false;

Upstream seems to have added tests. Please explain the reason for disabling tests in a comment near this line.
