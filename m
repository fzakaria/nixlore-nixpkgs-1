From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wired: init at 0.10.6
Date: Mon, 21 Oct 2024 16:12:17 +0000
Message-ID: <350270.rc1809110316@nixpkgs.nixlore.dev>
In-Reply-To: <350270.r2382587891@nixpkgs.nixlore.dev>
References: <350270@nixpkgs.nixlore.dev> <350270.r2382587891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350270#discussion_r1809110316
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wired-notify/package.nix b/pkgs/by-name/wi/wired-notify/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "wired-notify";
> +  version = "0.10.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "Toqozz";
> +    repo = pname;

```suggestion
    repo = "wired-notify";
```

Doesn't change. Should be hardcoded.
