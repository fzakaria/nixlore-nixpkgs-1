From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microfetch: init at 0.3.3
Date: Tue, 06 Aug 2024 05:40:57 +0000
Message-ID: <332340.rc1704937642@nixpkgs.nixlore.dev>
In-Reply-To: <332340.patch.27e83d216998@nixpkgs.nixlore.dev>
References: <332340@nixpkgs.nixlore.dev> <332340.patch.27e83d216998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332340#discussion_r1704937642
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microfetch/package.nix b/pkgs/by-name/mi/microfetch/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "microfetch";
> +  version = "0.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "NotAShelf";
> +    repo = "microfetch";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-7pCy8x0HiQeuNZ3/0w4CyBkcrwn+xSuZBmrU3fZIC/c=";

```suggestion
    hash = "sha256-iBfnui7xrx31euYnQxoJf1xXFYFiJnDMadLRAiRCN04=";
```
