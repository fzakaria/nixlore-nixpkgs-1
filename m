From: "nartsisss" <nartsisss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sarasa-term-nerdfont: init at 1.1.0
Date: Sun, 06 Oct 2024 20:58:36 +0000
Message-ID: <346943.rc1789249646@nixpkgs.nixlore.dev>
In-Reply-To: <346943.patch.64fafe6b4894@nixpkgs.nixlore.dev>
References: <346943@nixpkgs.nixlore.dev> <346943.patch.64fafe6b4894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346943#discussion_r1789249646
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    longDescription = "Sarasa Term SC Nerd font is based on Sarasa Term SC font. Nerd fonts
> +    patch program is modified, Nerd fonts is merged into Sarasa Term SC by this program,
> +    and then some post-processing is done to form the final font.
> +
> +    This font is especially suitable for Simplified Chinese users to use in terminal or code editor.";
> +    homepage = "https://github.com/laishulu/Sarasa-Term-SC-Nerd";
> +    license = licenses.ofl;
> +    maintainers = with maintainers; [ mkenkel ];

```suggestion
    maintainers = with lib.maintainers; [ mkenkel ];
```
