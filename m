From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newlisp: init at 10.7.5
Date: Mon, 28 Oct 2024 11:24:14 +0000
Message-ID: <326778.rc1818890925@nixpkgs.nixlore.dev>
In-Reply-To: <326778.patch.3c406f13b521@nixpkgs.nixlore.dev>
References: <326778@nixpkgs.nixlore.dev> <326778.patch.3c406f13b521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326778#discussion_r1818890925
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "10.7.5";
> +
> +  src = fetchurl {
> +    url = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}.tgz";
> +    hash = "sha256-3C0P9lHCsnW8SvOvi6WYUab7bh6t3CCudftgsekBJuw=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  buildInputs = [
```
