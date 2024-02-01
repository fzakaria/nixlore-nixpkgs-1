From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 01 Feb 2024 20:59:42 +0000
Message-ID: <278454.rc1475142426@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1475142426
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    inherit python;
> +    tests = {
> +      inherit (nixosTests) mealie;
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "A Place for All Your Recipes";

Even though this is a bit of duplication for the `longDescription`, I find value in being able to know roughly what the software is just reading the shorter description.

```suggestion
    description = "A self-hosted recipe manager and meal planner";
```
