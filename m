From: "ilarvne" <ilarvne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnicli: init at 2025.4.0
Date: Wed, 09 Apr 2025 18:51:29 +0000
Message-ID: <397421.rc2035942221@nixpkgs.nixlore.dev>
In-Reply-To: <397421.patch.fe388d3f91d1@nixpkgs.nixlore.dev>
References: <397421@nixpkgs.nixlore.dev> <397421.patch.fe388d3f91d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397421#discussion_r2035942221
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnicli/package.nix b/pkgs/by-name/om/omnicli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "omnicli";
> +  version = "2025.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "xaf";
> +    repo = "omni";
> +    tag = "v${version}";
> +    sha256 = "sha256-NRazjD20mmpe8dOoJNu8e/H8IRRkf/MLGKIxbw26Vbk=";

```suggestion
    hash = "sha256-NRazjD20mmpe8dOoJNu8e/H8IRRkf/MLGKIxbw26Vbk=";
```
