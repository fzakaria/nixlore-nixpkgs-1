From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] majima: init at 0.4.0
Date: Fri, 01 Dec 2023 10:37:23 +0000
Message-ID: <269405.rc1411913863@nixpkgs.nixlore.dev>
In-Reply-To: <269405.patch.7601067f3034@nixpkgs.nixlore.dev>
References: <269405@nixpkgs.nixlore.dev> <269405.patch.7601067f3034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269405#discussion_r1411913863
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/majima/package.nix b/pkgs/by-name/ma/majima/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +    rev = version;
> +    hash = "sha256-S62DQfvZFg8C26YG+fIVJj5cJ6mz73JXSgdu5yoK0Yo=";
> +  };
> +
> +  cargoHash = "sha256-zMQO6McnnGbp52A9n/h6yZTU9VH7vak2TSP0HLqDlKw=";
> +
> +  meta = {
> +    description = "Generate random usernames quickly and in various formats.";

```suggestion
    description = "Generate random usernames quickly and in various formats";
```
