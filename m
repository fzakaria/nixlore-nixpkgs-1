From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pdftms: init at 0-unstable-2025-02-14
Date: Fri, 14 Feb 2025 16:28:51 +0000
Message-ID: <382059.rc1956419321@nixpkgs.nixlore.dev>
In-Reply-To: <382059.patch.40b37bb42422@nixpkgs.nixlore.dev>
References: <382059@nixpkgs.nixlore.dev> <382059.patch.40b37bb42422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382059#discussion_r1956419321
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdftms/package.nix b/pkgs/by-name/pd/pdftms/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "pdftms";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "pingponghero12";
> +    repo = "pdftms";
> +    rev = "main";

```suggestion
    rev = "c06fb29e9bd8d7cdd441c9d8e4ff05af0c0ed229";
```
