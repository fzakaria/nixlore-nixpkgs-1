From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.21.1 -> 0.21.2
Date: Fri, 26 Jul 2024 08:50:40 +0000
Message-ID: <330099.rc1692726981@nixpkgs.nixlore.dev>
In-Reply-To: <330099.patch.8f509ee7483f@nixpkgs.nixlore.dev>
References: <330099@nixpkgs.nixlore.dev> <330099.patch.8f509ee7483f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330099#discussion_r1692726981
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -1,19 +1,25 @@
> [...]
>    pname = "freetube";
> -  version = "0.21.1";
> +  version = "0.21.2";
>  
>    src = fetchurl {
>      url = "https://github.com/FreeTubeApp/FreeTube/releases/download/v${version}-beta/freetube_${version}_amd64.AppImage";
> -    sha256 = "sha256-HAtOWa/2j8xIICz8BQcG9X4t5Wu+VjlpWUGcTVteeME=";
> +    sha256 = "sha256-Mk8qHDiUs2Nd8APMR8q1wZhTtxyzRhBAeXew9ogC3nk=";

```suggestion
    hash = "sha256-Mk8qHDiUs2Nd8APMR8q1wZhTtxyzRhBAeXew9ogC3nk=";
```
