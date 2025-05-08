From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nightlight: init
Date: Thu, 08 May 2025 18:19:04 +0000
Message-ID: <400178.rc2080224790@nixpkgs.nixlore.dev>
In-Reply-To: <400178.patch.c53f219b53e2@nixpkgs.nixlore.dev>
References: <400178@nixpkgs.nixlore.dev> <400178.patch.c53f219b53e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400178#discussion_r2080224790
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nightlight/package.nix b/pkgs/by-name/ni/nightlight/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "nightlight";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "smudge";
> +    repo = "nightlight";
> +    tag = "v${version}";
> +    sha256 = "sha256-NOphjrqsnO5693Zw3NkX3c74I3PdJ8W6sxYwOEJ1yCU=";

What's wrong with sha256 =?
