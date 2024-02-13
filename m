From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: 3.3a -> 3.4
Date: Tue, 13 Feb 2024 13:53:35 +0000
Message-ID: <288507.rc1487898464@nixpkgs.nixlore.dev>
In-Reply-To: <288507.patch.0976b724de72@nixpkgs.nixlore.dev>
References: <288507@nixpkgs.nixlore.dev> <288507.patch.0976b724de72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288507#discussion_r1487898464
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
> @@ -25,21 +25,17 @@ in
> [...]
>    outputs = [ "out" "man" ];
>  
>    src = fetchFromGitHub {
>      owner = "tmux";
>      repo = "tmux";
>      rev = finalAttrs.version;
> -    sha256 = "sha256-SygHxTe7N4y7SdzKixPFQvqRRL57Fm8zWYHfTpW+yVY=";
> +    sha256 = "sha256-RX3RZ0Mcyda7C7im1r4QgUxTnp95nfpGgQ2HRxr0s64=";

Might be a good opportunity to modernize this package:

```suggestion
    hash = "sha256-RX3RZ0Mcyda7C7im1r4QgUxTnp95nfpGgQ2HRxr0s64=";
```
