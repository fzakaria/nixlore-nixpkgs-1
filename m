From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-grab: init at 0.3.0
Date: Fri, 06 Dec 2024 10:07:53 +0000
Message-ID: <346658.rc1872978927@nixpkgs.nixlore.dev>
In-Reply-To: <346658.patch.c933df874ca0@nixpkgs.nixlore.dev>
References: <346658@nixpkgs.nixlore.dev> <346658.patch.c933df874ca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346658#discussion_r1872978927
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grip-grab/package.nix b/pkgs/by-name/gr/grip-grab/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alexpasmantier";
> +    repo = "grip-grab";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-5nKDeJ5d9ECd9zvSK22zN15m8qCt/L3VKem9hVQzLzU=";
> +  };
> +
> +  cargoHash = "sha256-NEoZYdZEhT4gPMm9fUn3WbFPIcjVhLLFxEvbQxVHV+k=";

```suggestion
  cargoHash = "sha256-g7YdNNN6YJiW8sQa1KMj5evVbLPObRXrKM5HoG87Kxc=";

  doCheck = false; # no tests
```
Test configuration takes quite some time to compile for no benefit.
