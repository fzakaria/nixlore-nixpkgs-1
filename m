From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmangler: init at 1.5-unstable-2019-07-24
Date: Sun, 03 Mar 2024 11:30:28 +0000
Message-ID: <290233.rc1510244226@nixpkgs.nixlore.dev>
In-Reply-To: <290233.patch.96bc182a2203@nixpkgs.nixlore.dev>
References: <290233@nixpkgs.nixlore.dev> <290233.patch.96bc182a2203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290233#discussion_r1510244226
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsmangler/package.nix b/pkgs/by-name/rs/rsmangler/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "digininja";
> +    repo = "RSMangler";
> +    rev = "e85da7d4a6e6241a92389aecf376077adc7544c3";
> +    hash = "sha256-DN20XzrlkunLyk4nkgytUJEtCOlFjWUUUAQ416l3Aug=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
  buildInputs = [ ruby ];
```
