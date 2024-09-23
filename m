From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpa2common: 2.2.18 -> 2.6.2
Date: Mon, 23 Sep 2024 11:44:30 +0000
Message-ID: <341416.rc1771252851@nixpkgs.nixlore.dev>
In-Reply-To: <341416.patch.1e6b54aeee11@nixpkgs.nixlore.dev>
References: <341416@nixpkgs.nixlore.dev> <341416.patch.1e6b54aeee11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341416#discussion_r1771252851
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arpa2common/default.nix b/pkgs/development/libraries/arpa2common/default.nix
> @@ -1,29 +1,39 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-eWfWaO6URCK2FWQ+NYAoeCONkovgsVDPSRQVCGFnW3s=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://gitlab.com/arpa2/arpa2common/-/commit/13ea82df60b87a5367db00a8c6f3502e8ecb7298.patch";
> +      hash = "";

```suggestion
      hash = "sha256-V9Dhr6PeArqXnuXmFuDjcirlGl7xovq7VQZsrbbMFSk=";
```
