From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ducker: init at 0.0.3
Date: Sun, 01 Dec 2024 18:24:34 +0000
Message-ID: <323004.rc1864975791@nixpkgs.nixlore.dev>
In-Reply-To: <323004.patch.d661c5146a1d@nixpkgs.nixlore.dev>
References: <323004@nixpkgs.nixlore.dev> <323004.patch.d661c5146a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323004#discussion_r1864975791
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/ducker/package.nix b/pkgs/by-name/du/ducker/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  cargoHash = "sha256-qRnduB1ZH6sSumRhtlKIm8heflvbutS5Xy2ODhFrQRQ=";
> +
> +  # There is no tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A terminal app for managing docker containers, inspired by K9s";

```suggestion
    description = "Terminal app for managing docker containers, inspired by K9s";
```
