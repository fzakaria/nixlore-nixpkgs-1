From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: 0.28.0 -> 0.29.1
Date: Fri, 08 Dec 2023 19:05:02 +0000
Message-ID: <272951.rc1420910635@nixpkgs.nixlore.dev>
In-Reply-To: <272951.patch.c2bb5fcd30b0@nixpkgs.nixlore.dev>
References: <272951@nixpkgs.nixlore.dev> <272951.patch.c2bb5fcd30b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272951#discussion_r1420910635
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> @@ -20,15 +20,15 @@
> [...]
>    disabled = !stdenv.isLinux;
>  
>    src = fetchFromGitHub {
>      owner = "iovisor";
>      repo = "bcc";
>      rev = "v${version}";
> -    sha256 = "sha256-+ecSaVroDC2bWbio4JsuwEvHQdCMpxLt7hIkeREMJs8=";
> +    sha256 = "sha256-+HYCweAI5axx0ZNFd/jLRXkUinRLDmKWMpLTk7FrEe0=";

```suggestion
    hash = "sha256-+HYCweAI5axx0ZNFd/jLRXkUinRLDmKWMpLTk7FrEe0=";
```
