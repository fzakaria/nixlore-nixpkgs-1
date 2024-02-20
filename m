From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc-go: init at 1.5.1
Date: Tue, 20 Feb 2024 08:19:02 +0000
Message-ID: <289946.rc1495403166@nixpkgs.nixlore.dev>
In-Reply-To: <289946.patch.2d78e1b237ef@nixpkgs.nixlore.dev>
References: <289946@nixpkgs.nixlore.dev> <289946.patch.2d78e1b237ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289946#discussion_r1495403166
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc-go/package.nix b/pkgs/by-name/ke/keepassxc-go/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "keepassxc-go";
> +  version = "1.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "MarkusFreitag";
> +    repo = pname;

```suggestion
    repo = "keepassxc-go";
```
