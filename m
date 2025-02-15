From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tailwindcss_4: init at 4.0.6
Date: Sat, 15 Feb 2025 23:31:13 +0000
Message-ID: <382426.rc1957208973@nixpkgs.nixlore.dev>
In-Reply-To: <382426.patch.9cd477490867@nixpkgs.nixlore.dev>
References: <382426@nixpkgs.nixlore.dev> <382426.patch.9cd477490867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382426#discussion_r1957208973
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    description = "Command-line tool for the CSS framework with composable CSS classes, standalone v4 CLI";
> +    homepage = "https://tailwindcss.com/blog/tailwindcss-v4";
> +    license = licenses.mit;
> +    sourceProvenance = [ sourceTypes.binaryNativeCode ];
> +    maintainers = [ maintainers.adamjhf ];
> +    mainProgram = "tailwindcss";
> +    platforms = platforms.darwin ++ platforms.linux;
> +  };

```suggestion
  meta = {
    description = "Command-line tool for the CSS framework with composable CSS classes, standalone v4 CLI";
    homepage = "https://tailwindcss.com/blog/tailwindcss-v4";
    license = lib.licenses.mit;
    sourceProvenance = [ sourceTypes.binaryNativeCode ];
    maintainers = [ lib.maintainers.adamjhf ];
    mainProgram = "tailwindcss";
    platforms = lib.platforms.darwin ++ lib.platforms.linux;
  };
```
