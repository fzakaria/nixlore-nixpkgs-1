From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: 0.99.0 -> 0.99.1
Date: Mon, 21 Oct 2024 02:41:28 +0000
Message-ID: <350114.rc1808032955@nixpkgs.nixlore.dev>
In-Reply-To: <350114.patch.fa25edac5b9a@nixpkgs.nixlore.dev>
References: <350114@nixpkgs.nixlore.dev> <350114.patch.fa25edac5b9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350114#discussion_r1808032955
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/highlight.nix b/pkgs/shells/nushell/plugins/highlight.nix
> @@ -9,15 +9,15 @@
> [...]
>    pname = "nushell_plugin_highlight";
> -  version = "1.3.1+0.98.0";
> +  version = "1.3.2+0.99.0";
>  
>    src = fetchFromGitHub {
>      repo = "nu-plugin-highlight";
>      owner = "cptpiepmatz";
>      rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
