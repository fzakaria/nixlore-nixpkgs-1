From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minutor: init at 2.21.0
Date: Sun, 17 Nov 2024 12:20:15 +0000
Message-ID: <356699.rc1845441273@nixpkgs.nixlore.dev>
In-Reply-To: <356699.patch.be835b400897@nixpkgs.nixlore.dev>
References: <356699@nixpkgs.nixlore.dev> <356699.patch.be835b400897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356699#discussion_r1845441273
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minutor/package.nix b/pkgs/by-name/mi/minutor/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "minutor";
> +  version = "2.21.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mrkite";
> +    repo = finalAttrs.pname;
> +    rev = "ref/tags/${finalAttrs.version}";
> +    sha256 = "0ldjnrk429ywf8cxdpjkam5k73s6fq7lvksandfn3xn7gl9np5rk";

```suggestion
    hash = "sha256-M5drE33H9mFds0rPTQ92Ro8zS1VT3tYZctwnQWa2slE=";
```
