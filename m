From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: 4.3.0 -> 5.0.0
Date: Sun, 21 Jan 2024 05:24:06 +0000
Message-ID: <282469.rc1460720477@nixpkgs.nixlore.dev>
In-Reply-To: <282469.patch.82aed8e6b53c@nixpkgs.nixlore.dev>
References: <282469@nixpkgs.nixlore.dev> <282469.patch.82aed8e6b53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282469#discussion_r1460720477
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/doitlive/default.nix b/pkgs/tools/misc/doitlive/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "doitlive";
> -  version = "4.3.0";
> +  version = "5.0.0";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "03qrs032x206xrl0x3z0fpvxgjivzz9rkmb11bqlk1id10707cac";
> +    sha256 = "sha256-jAoibszDpQJjiNCZDhX3fLniALOG7r9YqaYEySkmMM4=";

```suggestion
    hash = "sha256-jAoibszDpQJjiNCZDhX3fLniALOG7r9YqaYEySkmMM4=";
```
