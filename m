From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snips-sh: init at 0.4.0
Date: Sat, 14 Sep 2024 08:37:19 +0000
Message-ID: <341494.rc1759697391@nixpkgs.nixlore.dev>
In-Reply-To: <341494.patch.62d918d66f03@nixpkgs.nixlore.dev>
References: <341494@nixpkgs.nixlore.dev> <341494.patch.62d918d66f03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341494#discussion_r1759697391
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snips-sh/package.nix b/pkgs/by-name/sn/snips-sh/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "passwordless, anonymous SSH-powered pastebin with a human-friendly TUI and web UI";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    homepage = "https://snips.sh";
> +    maintainers = with maintainers; [ jeremiahs ];
> +    mainProgram = "snips.sh";

```suggestion
  meta = {
    description = "passwordless, anonymous SSH-powered pastebin with a human-friendly TUI and web UI";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    homepage = "https://snips.sh";
    maintainers = with lib.maintainers; [ jeremiahs ];
    mainProgram = "snips.sh";
```

Not required but better to
