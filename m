From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensed: init at 5.0.0
Date: Wed, 17 Apr 2024 08:28:32 +0000
Message-ID: <304022.rc1568438045@nixpkgs.nixlore.dev>
In-Reply-To: <304022.patch.4689b8cd078d@nixpkgs.nixlore.dev>
References: <304022@nixpkgs.nixlore.dev> <304022.patch.4689b8cd078d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304022#discussion_r1568438045
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/licensed/package.nix b/pkgs/by-name/li/licensed/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +  gemdir = ./.;
> +  exes = [ name ];
> +
> +  passthru.updateScript = bundlerUpdateScript name;
> +
> +  meta = {
> +    description = "A Ruby gem to cache and verify the licenses of dependencies";
> +    homepage = "https://github.com/github/${name}";

```suggestion
    homepage = "https://github.com/github/licensed";
```
