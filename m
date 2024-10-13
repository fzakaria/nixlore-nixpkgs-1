From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] couchbase-shell: init at 1.0.0
Date: Sun, 13 Oct 2024 10:51:01 +0000
Message-ID: <347727.rc1798244574@nixpkgs.nixlore.dev>
In-Reply-To: <347727.patch.58d3118e612e@nixpkgs.nixlore.dev>
References: <347727@nixpkgs.nixlore.dev> <347727.patch.58d3118e612e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347727#discussion_r1798244574
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/couchbase-shell/package.nix b/pkgs/by-name/co/couchbase-shell/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "couchbase-shell";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "couchbaselabs";
> +    repo = pname;

```suggestion
    repo = "couchbase-shell";
```
