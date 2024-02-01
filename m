From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 01 Feb 2024 21:00:24 +0000
Message-ID: <278454.rc1475143729@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1475143729
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    description = "A Place for All Your Recipes";
> +    longDescription = ''
> +      Mealie is a self hosted recipe manager and meal planner with a RestAPI backend and a reactive frontend
> +      application built in NuxtJS for a pleasant user experience for the whole family. Easily add recipes into your
> +      database by providing the URL and Mealie will automatically import the relevant data or add a family recipe with
> +      the UI editor.
> +    '';
> +    homepage = "https://nightly.mealie.io";

```suggestion
    homepage = "https://nightly.mealie.io";
    changelog = "https://github.com/mealie-recipes/mealie/releases/tag/${src.rev}"
```
