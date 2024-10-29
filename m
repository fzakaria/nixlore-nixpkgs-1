From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper-sws-extension: init at 2.12.1
Date: Tue, 29 Oct 2024 12:38:27 +0000
Message-ID: <285832.rc1820716343@nixpkgs.nixlore.dev>
In-Reply-To: <285832.patch.bca4b1c8ac75@nixpkgs.nixlore.dev>
References: <285832@nixpkgs.nixlore.dev> <285832.patch.bca4b1c8ac75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285832#discussion_r1820716343
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaper-sws-extension/package.nix b/pkgs/by-name/re/reaper-sws-extension/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-ALntLopjjzZaBsSapzuV4WCkmaUvcR8DtiWI+pvE8g4=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ php perl git pkg-config gtk3 ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Add `lib.` where needed below.
