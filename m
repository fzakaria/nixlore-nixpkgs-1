From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeditor: init at 2.8.1
Date: Sun, 27 Oct 2024 09:31:21 +0000
Message-ID: <351582.rc1818022338@nixpkgs.nixlore.dev>
In-Reply-To: <351582.patch.c92e591bdad2@nixpkgs.nixlore.dev>
References: <351582@nixpkgs.nixlore.dev> <351582.patch.c92e591bdad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351582#discussion_r1818022338
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "SkEditor is an app for editing Skript files";
> +    homepage = "https://github.com/SkEditorTeam/SkEditor";
> +    changelog = "https://github.com/SkEditorTeam/SkEditor/releases/tag/v${version}";
> +    licence = licenses.mit;
> +    maintainers = with maintainers; [ eveeifyeve ];

```suggestion
  meta = {
    description = "SkEditor is an app for editing Skript files";
    homepage = "https://github.com/SkEditorTeam/SkEditor";
    changelog = "https://github.com/SkEditorTeam/SkEditor/releases/tag/v${version}";
    licence = lib.licenses.mit;
    maintainers = with lib.maintainers; [ eveeifyeve ];
```
