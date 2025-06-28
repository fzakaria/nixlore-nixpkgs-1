From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-lancache-prefill: init at 3.3.0
Date: Sat, 28 Jun 2025 19:05:55 +0000
Message-ID: <420791.rc2173495210@nixpkgs.nixlore.dev>
In-Reply-To: <420791.patch.69e96cf207b9@nixpkgs.nixlore.dev>
References: <420791@nixpkgs.nixlore.dev> <420791.patch.69e96cf207b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420791#discussion_r2173495210
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steam-lancache-prefill/package.nix b/pkgs/by-name/st/steam-lancache-prefill/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +buildDotnetModule (finalAttrs: {
> +  pname = "steam-lancache-prefill";
> +  version = "3.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tpill90";
> +    repo = "steam-lancache-prefill";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
