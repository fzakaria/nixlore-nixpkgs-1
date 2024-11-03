From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add sublist3r package for subdomain enumeration
Date: Sun, 03 Nov 2024 21:04:02 +0000
Message-ID: <353380.rc1827065992@nixpkgs.nixlore.dev>
In-Reply-To: <353380.patch.998c1ca86381@nixpkgs.nixlore.dev>
References: <353380@nixpkgs.nixlore.dev> <353380.patch.998c1ca86381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353380#discussion_r1827065992
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sublist3r/package.nix b/pkgs/by-name/su/sublist3r/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "sublist3r";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "aboul3la";
> +    repo = "Sublist3r";
> +    rev = "refs/heads/master"; # Alternatively, use a specific commit or tag
> +    sha256 = "0iz94bqsx6v4jj68h4673hq5z1ymlbcjrm8ybnb0w7q863gdpfcy";

SRi hashes are preferred nowadays.

```suggestion
    hash = "sha256-.....";
```
