From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papilo: init at 2.3.0
Date: Fri, 23 Aug 2024 22:27:39 +0000
Message-ID: <273295.rc1729571367@nixpkgs.nixlore.dev>
In-Reply-To: <273295.patch.06ce1d333091@nixpkgs.nixlore.dev>
References: <273295@nixpkgs.nixlore.dev> <273295.patch.06ce1d333091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273295#discussion_r1729571367
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papilo/package.nix b/pkgs/by-name/pa/papilo/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "papilo";
> +  version = "2.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "scipopt";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "papilo";
```
