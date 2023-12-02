From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] istioctl: 1.18.2 -> 1.20.0
Date: Sat, 02 Dec 2023 22:48:57 +0000
Message-ID: <271750.rc1412891493@nixpkgs.nixlore.dev>
In-Reply-To: <271750.patch.2f96d436cef9@nixpkgs.nixlore.dev>
References: <271750@nixpkgs.nixlore.dev> <271750.patch.2f96d436cef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271750#discussion_r1412891493
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/istioctl/default.nix b/pkgs/applications/networking/cluster/istioctl/default.nix
> @@ -2,27 +2,29 @@
> [...]
> +  version = "1.20.0";
>  
>    src = fetchFromGitHub {
>      owner = "istio";
>      repo = "istio";
>      rev = version;
> -    sha256 = "sha256-eSftWXwV8W/mpxZNvUUDS27z3vU36vJj/z0/Wo5qEts=";
> +    sha256 = "sha256-V07e0IbHlQLSVxzWClHX8PrwKY4DaMZmwy3IwGTD7jI=";

```suggestion
    hash = "sha256-V07e0IbHlQLSVxzWClHX8PrwKY4DaMZmwy3IwGTD7jI=";
```
