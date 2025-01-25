From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: init at 0.25.0
Date: Sat, 25 Jan 2025 20:27:19 +0000
Message-ID: <353879.rc1929605006@nixpkgs.nixlore.dev>
In-Reply-To: <353879.patch.801551c91747@nixpkgs.nixlore.dev>
References: <353879@nixpkgs.nixlore.dev> <353879.patch.801551c91747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353879#discussion_r1929605006
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "jj-fzf";
> +  version = "0.25.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tim-janik";
> +    repo = "jj-fzf";
> +    rev = "refs/tags/v${version}";

Nitpick:

```suggestion
    tag = "v${version}";
```
