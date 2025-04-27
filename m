From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libacars: init at 2.2.0
Date: Sun, 27 Apr 2025 21:31:45 +0000
Message-ID: <402348.rc2062726708@nixpkgs.nixlore.dev>
In-Reply-To: <402348.patch.62a10d9cbeb1@nixpkgs.nixlore.dev>
References: <402348@nixpkgs.nixlore.dev> <402348.patch.62a10d9cbeb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402348#discussion_r2062726708
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libacars/package.nix b/pkgs/by-name/li/libacars/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libacars";
> +  version = "2.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "szpajder";
> +    repo = "libacars";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
This is the new preferred way to fetch tagged releases.
