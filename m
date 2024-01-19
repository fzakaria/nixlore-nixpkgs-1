From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htb-toolkit: init at unstable-2024-01-17
Date: Fri, 19 Jan 2024 07:42:30 +0000
Message-ID: <281650.rc1458509171@nixpkgs.nixlore.dev>
In-Reply-To: <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
References: <281650@nixpkgs.nixlore.dev> <281650.patch.40aee16dce1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281650#discussion_r1458509171
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/htb-toolkit/package.nix b/pkgs/by-name/ht/htb-toolkit/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "htb-toolkit";
> +  version = "unstable-2024-01-17";
> +
> +  src = fetchFromGitHub {
> +    owner = "D3vil0p3r";
> +    repo = "htb-toolkit";
> +    rev = "54e11774ea8746ea540548082d3b25c22306b4fc";

```suggestion
    # https://github.com/D3vil0p3r/htb-toolkit/issues/3
    rev = "54e11774ea8746ea540548082d3b25c22306b4fc";
```
