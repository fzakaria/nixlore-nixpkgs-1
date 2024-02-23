From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] novops: init at v0.12.0
Date: Fri, 23 Feb 2024 22:00:01 +0000
Message-ID: <290658.rc1501215813@nixpkgs.nixlore.dev>
In-Reply-To: <290658.patch.58be68544f76@nixpkgs.nixlore.dev>
References: <290658@nixpkgs.nixlore.dev> <290658.patch.58be68544f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290658#discussion_r1501215813
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/novops/package.nix b/pkgs/by-name/no/novops/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "novops";
> +  version = "0.12.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "PierreBeucher";
> +    repo = pname;

```suggestion
    repo = "novops";
```
