From: "noamsto" <noamsto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aicommit2: init at 2.1.5
Date: Tue, 17 Sep 2024 18:45:13 +0000
Message-ID: <329349.rc1763731390@nixpkgs.nixlore.dev>
In-Reply-To: <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
References: <329349@nixpkgs.nixlore.dev> <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329349#discussion_r1763731390
X-GitHub-Login: noamsto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aicommit2/package.nix b/pkgs/by-name/ai/aicommit2/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  pname = "aicommit2";
> +  version = "1.12.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "tak-bro";
> +    repo = "aicommit2";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-WKegxSnw7YgSa0H0pxhQws9MgYa08x3F/Q5MIePnTY4=";

```suggestion
    hash = "sha256-O6IqLd1GNQVZ87b2al4Oz8tEtxZUfa+LNQR8bTXga2k=";
```
