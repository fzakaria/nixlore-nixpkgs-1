From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awatcher: init at 0.2.7
Date: Thu, 20 Jun 2024 15:17:42 +0000
Message-ID: <321249.rc1647754141@nixpkgs.nixlore.dev>
In-Reply-To: <321249.patch.5087994d6d33@nixpkgs.nixlore.dev>
References: <321249@nixpkgs.nixlore.dev> <321249.patch.5087994d6d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321249#discussion_r1647754141
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awatcher/package.nix b/pkgs/by-name/aw/awatcher/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "aw-client-rust-0.1.0" = "sha256-fCjVfmjrwMSa8MFgnC8n5jPzdaqSmNNdMRaYHNbs8Bo=";
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "Awatcher is a window activity and idle watcher for ActivityWatcher with an optional tray and UI for statistics.";

```suggestion
    description = "A window activity and idle watcher for ActivityWatcher with an optional tray and UI for statistics";
```
