From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundalike: init at 0.1.2
Date: Thu, 13 Mar 2025 18:00:13 +0000
Message-ID: <388332.rc1994064153@nixpkgs.nixlore.dev>
In-Reply-To: <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
References: <388332@nixpkgs.nixlore.dev> <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388332#discussion_r1994064153
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundalike/package.nix b/pkgs/by-name/so/soundalike/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "soundalike";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "derat";
> +    repo = "soundalike";
> +    rev = "v${version}";

You missed a small thing from my earlier review:

```suggestion
    tag = "v${version}";
```
