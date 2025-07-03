From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frescobaldi: 3.3.0 -> 4.0.3
Date: Thu, 03 Jul 2025 07:52:54 +0000
Message-ID: <421911.rc2182112871@nixpkgs.nixlore.dev>
In-Reply-To: <421911.patch.8d0995edd32e@nixpkgs.nixlore.dev>
References: <421911@nixpkgs.nixlore.dev> <421911.patch.8d0995edd32e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421911#discussion_r2182112871
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frescobaldi/package.nix b/pkgs/by-name/fr/frescobaldi/package.nix
> @@ -8,35 +8,40 @@
> [...]
> +    owner = "frescobaldi";
>      repo = "frescobaldi";
>      tag = "v${version}";
> -    sha256 = "sha256-Q6ruthNcpjLlYydUetkuTECiCIzu055bw40O8BPGq/A=";
> +    sha256 = "sha256-fTTHhoQJUOYncYkKb9jwp9i0hCoQpClvVlil/A6r8UI=";
>    };
>  
>    propagatedBuildInputs = with python3Packages; [

Since it's moving to pyproject, consider this naming
```suggestion
  dependencies = with python3Packages; [
```
(see the Nixpkgs manual)
