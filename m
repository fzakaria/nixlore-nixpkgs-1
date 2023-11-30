From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gruvbox-plus-icons: init at unstable-2023-11-30
Date: Thu, 30 Nov 2023 20:14:43 +0000
Message-ID: <271268.rc1411213114@nixpkgs.nixlore.dev>
In-Reply-To: <271268.r1758367955@nixpkgs.nixlore.dev>
References: <271268@nixpkgs.nixlore.dev> <271268.r1758367955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271268#discussion_r1411213114
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/material-cursors/default.nix b/pkgs/data/icons/material-cursors/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "varlesh";
> +    repo = "material-cursors";
> +    rev = "2a5f302fefe04678c421473bed636b4d87774b4a";
> +    hash = "sha256-uC2qx3jF4d2tGLPnXEpogm0vyC053MvDVVdVXX8AZ60=";
> +  };
> +
> +  nativeBuildInputs = with pkgs; [

```suggestion
  nativeBuildInputs = [
```
