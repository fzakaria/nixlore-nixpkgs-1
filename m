From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octodns-cloudflare: init at 0.0.9
Date: Tue, 18 Feb 2025 11:46:14 +0000
Message-ID: <383034.rc1959580541@nixpkgs.nixlore.dev>
In-Reply-To: <383034.patch.a7dee58c3909@nixpkgs.nixlore.dev>
References: <383034@nixpkgs.nixlore.dev> <383034.patch.a7dee58c3909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383034#discussion_r1959580541
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/octodns/providers/cloudflare/default.nix b/pkgs/tools/networking/octodns/providers/cloudflare/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "octodns";
> +    repo = "octodns-cloudflare";
> +    rev = "6edf23f8b8612a91c7a116905a413a04b718be14";

```suggestion
    tag = "v${version}";
```
