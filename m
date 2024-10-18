From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnslookup: init at 1.11.1
Date: Fri, 18 Oct 2024 21:07:28 +0000
Message-ID: <349630.rc1807017583@nixpkgs.nixlore.dev>
In-Reply-To: <349630.patch.5d9990a7fe23@nixpkgs.nixlore.dev>
References: <349630@nixpkgs.nixlore.dev> <349630.patch.5d9990a7fe23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349630#discussion_r1807017583
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnslookup/package.nix b/pkgs/by-name/dn/dnslookup/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +buildGoModule rec {
> +  pname = "dnslookup";
> +  version = "1.11.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ameshkov";
> +    repo = "dnslookup";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
