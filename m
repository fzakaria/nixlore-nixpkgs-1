From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lucida-downloader: init at 0.2.0
Date: Wed, 21 May 2025 22:02:26 +0000
Message-ID: <409561.rc2101247636@nixpkgs.nixlore.dev>
In-Reply-To: <409561.patch.2b1782e2a2a1@nixpkgs.nixlore.dev>
References: <409561@nixpkgs.nixlore.dev> <409561.patch.2b1782e2a2a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409561#discussion_r2101247636
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lucida-downloader/package.nix b/pkgs/by-name/lu/lucida-downloader/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "lucida-downloader";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jelni";
> +    repo = "lucida-downloader";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
