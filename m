From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.terminaltables3: init at 4.0.0
Date: Wed, 06 Nov 2024 07:41:04 +0000
Message-ID: <353928.rc1830522109@nixpkgs.nixlore.dev>
In-Reply-To: <353928.patch.0000a5db7fe4@nixpkgs.nixlore.dev>
References: <353928@nixpkgs.nixlore.dev> <353928.patch.0000a5db7fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353928#discussion_r1830522109
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/terminaltables3/default.nix b/pkgs/development/python-modules/terminaltables3/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-Tj7v4gmqiQBaCjTRUlc5QkVpcp7im15kqN1Rxevat38=";
> +  };
> +
> +  meta = with lib; {
> +    description = "Display simple tables in terminals";
> +    homepage = "https://github.com/matthewdeanmartin/terminaltables3";
> +    license = licenses.mit;

```suggestion
  meta = {
    description = "Display simple tables in terminals";
    homepage = "https://github.com/matthewdeanmartin/terminaltables3";
    license = lib.licenses.mit;
```
New packages need a maintainer
