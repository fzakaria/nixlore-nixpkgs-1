From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Wed, 02 Apr 2025 14:57:02 +0000
Message-ID: <287852.rc2025017445@nixpkgs.nixlore.dev>
In-Reply-To: <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev> <287852.patch.ba8b6022112a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#discussion_r2025017445
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/factor.section.md b/doc/languages-frameworks/factor.section.md
> @@ -0,0 +1,231 @@
> [...]
> +
> +It provides the additional attributes `vocabName` and `binName` to cope with naming deviations.
> +The `deploy.factor` file controls how the application is deployed and is documented in the Factor online documentation on the `deploy` facility.
> +
> +Use the `preInstall` or `postInstall` hooks to copy additional files and directories to `out/`.
> +The function itself only builds the application in `/lib/factor/` and a wrapper in `/bin/`.
> +
> +A more complex example shows how to specify runtime dependencies and additional factor vocabularies at the example of the `painter` Factor application:

Factor* (capital)
