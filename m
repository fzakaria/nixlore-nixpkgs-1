From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: init at 1.27.17
Date: Tue, 12 Nov 2024 12:20:27 +0000
Message-ID: <355405.rc1838008059@nixpkgs.nixlore.dev>
In-Reply-To: <355405.patch.33aec5e694ae@nixpkgs.nixlore.dev>
References: <355405@nixpkgs.nixlore.dev> <355405.patch.33aec5e694ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355405#discussion_r1838008059
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "gollama";
> +  version = "1.27.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "sammcj";
> +    repo = pname;

```suggestion
    repo = "gollama";
```
