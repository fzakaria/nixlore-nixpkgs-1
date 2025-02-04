From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clock-tui: init at 0.5.0
Date: Tue, 04 Feb 2025 12:52:11 +0000
Message-ID: <379216.rc1941109355@nixpkgs.nixlore.dev>
In-Reply-To: <379216.patch.1529ce7c5c4d@nixpkgs.nixlore.dev>
References: <379216@nixpkgs.nixlore.dev> <379216.patch.1529ce7c5c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379216#discussion_r1941109355
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clock-tui/package.nix b/pkgs/by-name/cl/clock-tui/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "race604";
> +    repo = "clock-tui";
> +    tag = "v${version}";
> +    hash = "sha256-sXfGm36WgL6h06cT9TowkaEaBB1roe4qP3OW2JJ3EwQ=";
> +  };
> +
> +  cargoHash = "sha256-oiQ8RiCPP2PCQv+oUb299ijWZHL1xR13/UPvVeMojYQ=";

```suggestion
  useFechCargoVendor = true;
  cargoHash = "sha256-oiQ8RiCPP2PCQv+oUb299ijWZHL1xR13/UPvVeMojYQ=";
```
(this will change the hash)
