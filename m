From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deb-s3: init at 0.11.8
Date: Thu, 14 Nov 2024 17:29:36 +0000
Message-ID: <301593.rc1842633051@nixpkgs.nixlore.dev>
In-Reply-To: <301593.patch.15308d06f57a@nixpkgs.nixlore.dev>
References: <301593@nixpkgs.nixlore.dev> <301593.patch.15308d06f57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301593#discussion_r1842633051
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deb-s3/package.nix b/pkgs/by-name/de/deb-s3/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +bundlerApp {
> +  pname = "deb-s3";
> +  exes = [ "deb-s3" ];
> +  gemdir = ./.;
> +
> +  meta = with lib; {
> +    description = "A simple utility to make creating and managing APT repositories on S3";

```suggestion
    description = "Simple utility to create and manage APT repositories on S3";
```
