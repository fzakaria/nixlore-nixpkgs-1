From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Tue, 02 Apr 2024 09:49:05 +0000
Message-ID: <300917.rc1547521888@nixpkgs.nixlore.dev>
In-Reply-To: <300917.patch.96659af19707@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.patch.96659af19707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1547521888
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crabfit-frontend/package.nix b/pkgs/by-name/cr/crabfit-frontend/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      src/i18n/locales/hi/help.json \
> +      src/i18n/locales/id/help.json \
> +      src/i18n/locales/it/help.json \
> +      src/i18n/locales/ko/help.json \
> +      src/i18n/locales/pt-BR/help.json \
> +      src/i18n/locales/pt-PT/help.json \
> +      src/i18n/locales/ru/help.json \
> +      --replace "@FRONTEND_URL@" "${frontend_url}"

```suggestion
      --replace-fail "@FRONTEND_URL@" "${frontend_url}"
```
