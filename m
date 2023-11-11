From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-export: init at 1.6.1
Date: Sat, 11 Nov 2023 10:27:12 +0000
Message-ID: <266722.rc1390196415@nixpkgs.nixlore.dev>
In-Reply-To: <266722.patch.241d92f36621@nixpkgs.nixlore.dev>
References: <266722@nixpkgs.nixlore.dev> <266722.patch.241d92f36621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266722#discussion_r1390196415
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-export/package.nix b/pkgs/by-name/si/signal-export/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = with lib; {
> +    mainProgram = "sigexport";
> +    homepage = "https://github.com/carderne/signal-export";
> +    description = "Export your Signal chats to markdown files with attachments.";
> +    platforms = platforms.unix;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ phaer ];

```suggestion
    maintainers = with maintainers; [ phaer picnoir ];
```

I'm interested by this one as well :)
