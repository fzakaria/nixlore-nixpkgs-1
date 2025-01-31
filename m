From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] display3d: init at 0.2.1
Date: Fri, 31 Jan 2025 23:07:04 +0000
Message-ID: <365657.rc1938074698@nixpkgs.nixlore.dev>
In-Reply-To: <365657.patch.c569f990dfab@nixpkgs.nixlore.dev>
References: <365657@nixpkgs.nixlore.dev> <365657.patch.c569f990dfab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365657#discussion_r1938074698
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/display3d/package.nix b/pkgs/by-name/di/display3d/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "renpenguin";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-1EAqnLlX/J9KkPKwa1LlLt8pvIS/eZth1OgVei82eP4=";
> +  };
> +
> +  cargoHash = "sha256-VKnB5iiEAFB4rE2le0KZyqvDSrnLzDGRirmR9q11NRE=";

```suggestion
	useFetchCargoVendor = true;
  cargoHash = "sha256-8PgZGUZTDHYKHqe8AKgOCxnEO2G96JBjp0m9obXItFs=";
```
