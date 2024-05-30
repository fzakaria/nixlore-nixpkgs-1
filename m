From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: 0.13.0 -> 0.13.1
Date: Thu, 30 May 2024 12:25:08 +0000
Message-ID: <315136.rc1620613385@nixpkgs.nixlore.dev>
In-Reply-To: <315136.patch.8aa77199da59@nixpkgs.nixlore.dev>
References: <315136@nixpkgs.nixlore.dev> <315136.patch.8aa77199da59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315136#discussion_r1620613385
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
> @@ -26,16 +26,16 @@
> [...]
> +  version = "0.13.1";
>  
>    src = fetchFromGitHub {
>      owner = "neovide";
>      repo = "neovide";
>      rev = version;
> -    sha256 = "sha256-lYahMSaagT6DloFMXT2lLPM1xX/9IEGNIPvbo1MQgSw=";
> +    sha256 = "sha256-vN4LwJdVU0OWBuG7omDYY3Q6QZ2pTyCxWxFzv9Z1/6I=";

```suggestion
    hash = "sha256-vN4LwJdVU0OWBuG7omDYY3Q6QZ2pTyCxWxFzv9Z1/6I=";
```

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub

hash is preferred
