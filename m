From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rucola: init at 0.4.1
Date: Sat, 26 Oct 2024 09:52:42 +0000
Message-ID: <341286.rc1817732263@nixpkgs.nixlore.dev>
In-Reply-To: <341286.patch.d9b684cda479@nixpkgs.nixlore.dev>
References: <341286@nixpkgs.nixlore.dev> <341286.patch.d9b684cda479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341286#discussion_r1817732263
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rucola/package.nix b/pkgs/by-name/ru/rucola/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  meta = {
> +    description = "Terminal-based markdown note manager";
> +    homepage = "https://github.com/Linus-Mussmaecher/rucola";
> +    changelog = "https://github.com/Linus-Mussmaecher/rucola/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ donovanglover ];
> +    mainProgram = "rucola";
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
