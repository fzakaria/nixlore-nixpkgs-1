From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ktor-cli: init at 0.2.0
Date: Thu, 19 Sep 2024 11:48:09 +0000
Message-ID: <342601.rc1766689741@nixpkgs.nixlore.dev>
In-Reply-To: <342601.patch.72b9344105e6@nixpkgs.nixlore.dev>
References: <342601@nixpkgs.nixlore.dev> <342601.patch.72b9344105e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342601#discussion_r1766689741
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/ktor-cli/package.nix b/pkgs/by-name/kt/ktor-cli/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule rec {
> +  pname = "ktor-cli";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ktorio";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "refs/tags/version";
```
