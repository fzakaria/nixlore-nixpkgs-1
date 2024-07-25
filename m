From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-alerts: init at 0.6.0
Date: Thu, 25 Jul 2024 04:30:51 +0000
Message-ID: <329812.rc1690781869@nixpkgs.nixlore.dev>
In-Reply-To: <329812@nixpkgs.nixlore.dev>
References: <329812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329812#discussion_r1690781869
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-alerts/default.nix b/pkgs/tools/text/mdbook-alerts/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = lib.optionals stdenv.isDarwin [CoreServices];
> +
> +  meta = with lib; {
> +    description = "Preprocessor for mdbook to support the inclusion of Markdown alerts";
> +    mainProgram = "mdbook-alerts";
> +    homepage = "https://github.com/lambdalisue/rs-mdbook-alerts";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [brianmcgillion matthiasbeyer];

```suggestion
    maintainers = with lib.maintainers; [brianmcgillion matthiasbeyer];
```
