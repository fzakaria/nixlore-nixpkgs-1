From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entropy: init at 1.0.7
Date: Mon, 06 Jan 2025 09:32:11 +0000
Message-ID: <317517.rc1903915677@nixpkgs.nixlore.dev>
In-Reply-To: <317517.patch.742c4b07746a@nixpkgs.nixlore.dev>
References: <317517@nixpkgs.nixlore.dev> <317517.patch.742c4b07746a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317517#discussion_r1903915677
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entropy/package.nix b/pkgs/by-name/en/entropy/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  vendorHash = "sha256-rELkSYwqfMFX++w6e7/7suzPaB91GhbqFsLaYCeeIm4=";
> +
> +  meta = {
> +    description = "Tool to scan your codebase for high entropy lines, which are often secrets";
> +    homepage = "https://github.com/EwenQuim/entropy";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ starsep ];

```suggestion
    maintainers = with lib.maintainers; [ starsep ];
    mainProgram = "entropy";
```
LGTM otherwise
