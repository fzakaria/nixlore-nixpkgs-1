From: "eetwas" <eetwas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] katrain: init at v1.17.0
Date: Tue, 17 Jun 2025 15:02:30 +0000
Message-ID: <408590.rc2152509828@nixpkgs.nixlore.dev>
In-Reply-To: <408590.patch.7c16f41f1005@nixpkgs.nixlore.dev>
References: <408590@nixpkgs.nixlore.dev> <408590.patch.7c16f41f1005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408590#discussion_r2152509828
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/katrain/package.nix b/pkgs/by-name/ka/katrain/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  version = "v1.17.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "sanderland";
> +    repo = "katrain";
> +    tag = version;
> +    hash = "sha256-v0VGjxayXLbBSXs/jkYeXgbyDg+JFLgxESDuh/qbg1U=";

I'm getting a different hash here

```suggestion
    hash = "sha256-2DHamhxsOPKldRVxKHUoGKZn1Ao9l4D+TB4NkroixbA=";
```
