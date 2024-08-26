From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: 7.3 -> 8.0
Date: Mon, 26 Aug 2024 14:52:15 +0000
Message-ID: <337100.rc1731370821@nixpkgs.nixlore.dev>
In-Reply-To: <337100.patch.06de6ba67f84@nixpkgs.nixlore.dev>
References: <337100@nixpkgs.nixlore.dev> <337100.patch.06de6ba67f84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337100#discussion_r1731370821
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
> @@ -12,16 +12,16 @@ in
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "avrdudes";
> -    repo = "avdude";
> +    repo = "avrdude";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-JqW3AOMmAfcy+PQRcqviWlxA6GoMSEfzIFt1pRYY7Dw=";
> +    sha256 = "w58HVCvKuWpGJwllupbj7ndeq4iE9LPs/IjFSUN0DOU=";

Please use an SRI hash here:

```
hash = "sha256-w58HVCvKuWpGJwllupbj7ndeq4iE9LPs/IjFSUN0DOU=";
```
