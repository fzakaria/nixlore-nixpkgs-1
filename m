From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trexio: init at 2.4.2
Date: Mon, 18 Mar 2024 19:40:45 +0000
Message-ID: <296940.rc1529157151@nixpkgs.nixlore.dev>
In-Reply-To: <296940.patch.0aed8a5178a8@nixpkgs.nixlore.dev>
References: <296940@nixpkgs.nixlore.dev> <296940.patch.0aed8a5178a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296940#discussion_r1529157151
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trexio/package.nix b/pkgs/by-name/tr/trexio/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  outputs = [ "out" "dev" ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "File format and library for the storage of quantum chemical wave functions";
> +    homepage = "https://github.com/TREX-CoE/trexio";

```suggestion
    homepage = "https://trex-coe.github.io/trexio/";
```
