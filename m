From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zip2hashcat: init at 1.0
Date: Sun, 27 Oct 2024 05:04:04 +0000
Message-ID: <351559.rc1817982737@nixpkgs.nixlore.dev>
In-Reply-To: <351559.patch.c387b01c7dec@nixpkgs.nixlore.dev>
References: <351559@nixpkgs.nixlore.dev> <351559.patch.c387b01c7dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351559#discussion_r1817982737
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zip2hashcat/package.nix b/pkgs/by-name/zi/zip2hashcat/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Processes input ZIP files into a format suitable for use with hashcat.";
> +    homepage = "https://github.com/hashstation/zip2hashcat";
> +    license = lib.licenses.mit;
> +    changelog = "https://github.com/hashstation/zip2hashcat/releases/tag/${version}";
> +    maintainers = with lib.maintainers; [ pyrox0 ];

```suggestion
    maintainers = with lib.maintainers; [ pyrox0 ];
    mainProgram = "zip2hashcat";
    platforms = lib.platforms.all;
```
