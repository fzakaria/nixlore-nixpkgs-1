From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: init at 1.4.4
Date: Thu, 18 Apr 2024 01:29:49 +0000
Message-ID: <297572.rc1569770569@nixpkgs.nixlore.dev>
In-Reply-To: <297572.patch.3cbd3952c92f@nixpkgs.nixlore.dev>
References: <297572@nixpkgs.nixlore.dev> <297572.patch.3cbd3952c92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297572#discussion_r1569770569
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    repo = "katawa-shoujo-re-engineered";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-RYJM/wGVWqIRZzHLUtUZ5mKUrUftDVaOwS1f/EpW6Tk=";
> +  };
> +
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = finalAttrs.meta.mainProgram;

Write it directly instead.

```suggestion
      name = "katawa-shoujo-re-engineered";
```
