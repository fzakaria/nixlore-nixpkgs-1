From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-toolbox: init at 1.8.0
Date: Mon, 15 Sep 2025 09:00:01 +0000
Message-ID: <417565.rc2348325753@nixpkgs.nixlore.dev>
In-Reply-To: <417565.rc2348006003@nixpkgs.nixlore.dev>
References: <417565@nixpkgs.nixlore.dev> <417565.rc2348006003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417565#discussion_r2348325753
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genai-toolbox/package.nix b/pkgs/by-name/ge/genai-toolbox/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  doCheck = false;

did that in [45f4ae0](https://github.com/NixOS/nixpkgs/commit/45f4ae0ef41429b8adb521d7c9646462b21468ea), i could probably find some hacky solution for the problematic tests, but idk if that makes the package better.
