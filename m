From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] zsh-autocomplete: add license
Date: Tue, 21 May 2024 22:08:49 +0000
Message-ID: <313477.rc1609003726@nixpkgs.nixlore.dev>
In-Reply-To: <313477@nixpkgs.nixlore.dev>
References: <313477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313477#discussion_r1609003726
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -1261,11 +1261,21 @@ in mkLicense lset) ({
> [...]
> + 
>    zlib = {
>      spdxId = "Zlib";
>      fullName = "zlib License";
>    };
>  
> +  zsh = {
> +    url ="https://github.com/zsh-users/zsh/blob/master/LICENCE";

```suggestion
    url = "https://github.com/zsh-users/zsh/blob/master/LICENCE";
```
