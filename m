From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relagit: init at 0.16.11
Date: Fri, 04 Jul 2025 02:59:51 +0000
Message-ID: <400061.rc2184194901@nixpkgs.nixlore.dev>
In-Reply-To: <400061.patch.b90dc7f635ea@nixpkgs.nixlore.dev>
References: <400061@nixpkgs.nixlore.dev> <400061.patch.b90dc7f635ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400061#discussion_r2184194901
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/relagit/package.nix b/pkgs/by-name/re/relagit/package.nix
> @@ -0,0 +1,163 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: rec {
> +  pname = "relagit";
> +  version = "0.16.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "relagit";
> +    repo = "relagit";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
