From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-draw: init at 0.3.0
Date: Fri, 29 Mar 2024 21:00:56 +0000
Message-ID: <300045.rc1544868701@nixpkgs.nixlore.dev>
In-Reply-To: <300045.patch.b56c11921422@nixpkgs.nixlore.dev>
References: <300045@nixpkgs.nixlore.dev> <300045.patch.b56c11921422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300045#discussion_r1544868701
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ascii-draw/package.nix b/pkgs/by-name/as/ascii-draw/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  meta = {
> +    description = "An app to draw diagrams or anything using only ASCII";
> +    homepage = "https://github.com/Nokse22/ascii-draw";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "ascii-draw";
> +    maintainers = with lib.maintainers; [ aleksana ];
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.linux;
```

https://github.com/Nokse22/ascii-draw/blob/fa082de8f84f81f5c239e0aeaaf67e33ef8d4cb9/src/ascii-draw.in#L34

https://www.gnu.org/software/gnulib/manual/html_node/bindtextdomain.html
