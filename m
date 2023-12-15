From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus-open-in-blackbox: init at 0.1.1
Date: Fri, 15 Dec 2023 12:17:21 +0000
Message-ID: <268752.rc1427912914@nixpkgs.nixlore.dev>
In-Reply-To: <268752.patch.54ad786ee2d3@nixpkgs.nixlore.dev>
References: <268752@nixpkgs.nixlore.dev> <268752.patch.54ad786ee2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268752#discussion_r1427912914
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix b/pkgs/by-name/na/nautilus-open-in-blackbox/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "nautilus-open-in-blackbox";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub
> +    {
> +      owner = "ppvan";
> +      repo = pname;

```suggestion
      repo = "nautilus-open-in-blackbox";
```
as repo and pname are semantically different
