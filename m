From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sblast: init at 0.7.0
Date: Wed, 30 Oct 2024 10:27:31 +0000
Message-ID: <343460.rc1822312710@nixpkgs.nixlore.dev>
In-Reply-To: <343460.r2404326871@nixpkgs.nixlore.dev>
References: <343460@nixpkgs.nixlore.dev> <343460.r2404326871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343460#discussion_r1822312710
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blast-ugjka/package.nix b/pkgs/by-name/bl/blast-ugjka/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "blast your linux audio to DLNA receivers";
> +    # license is "MIT+NoAI": <https://github.com/ugjka/blast/blob/main/LICENSE>
> +    license = licenses.unfree;
> +    homepage = "https://github.com/ugjka/blast";
> +    maintainers = with maintainers; [ colinsane ];
> +    platforms = platforms.linux;

```suggestion
    license = lib.licenses.unfree;
    homepage = "https://github.com/ugjka/blast";
    maintainers = with lib.maintainers; [ colinsane ];
    platforms = lib.platforms.linux;
    mainProgram = "blast";
```
