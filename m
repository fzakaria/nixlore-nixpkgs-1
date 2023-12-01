From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnscontrol: 4.6.1 -> 4.6.2
Date: Fri, 01 Dec 2023 03:22:50 +0000
Message-ID: <271327.rc1411557981@nixpkgs.nixlore.dev>
In-Reply-To: <271327.patch.0940898ca1d2@nixpkgs.nixlore.dev>
References: <271327@nixpkgs.nixlore.dev> <271327.patch.0940898ca1d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271327#discussion_r1411557981
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/dnscontrol/default.nix b/pkgs/applications/networking/dnscontrol/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "4.6.2";
>  
>    src = fetchFromGitHub {
>      owner = "StackExchange";
>      repo = "dnscontrol";
>      rev = "v${version}";
> -    sha256 = "sha256-FJxr3uq2f8jDG3g06SRO8sTIc6qHqSAOJVYHr4Ug1ag=";
> +    sha256 = "sha256-FcEpUNFPwottpuIsO53voucKULTkWOdbDgEXKYLb9LQ=";

```suggestion
    hash = "sha256-FcEpUNFPwottpuIsO53voucKULTkWOdbDgEXKYLb9LQ=";
```
