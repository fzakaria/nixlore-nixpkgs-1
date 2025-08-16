From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] probe-rs-udev-rules: init at 0-unstable-2024-02-25 & picoprobe-udev-rules: remove/rename
Date: Sat, 16 Aug 2025 00:25:21 +0000
Message-ID: <373008.rc2280065020@nixpkgs.nixlore.dev>
In-Reply-To: <373008.patch.380c7975fd0d@nixpkgs.nixlore.dev>
References: <373008@nixpkgs.nixlore.dev> <373008.patch.380c7975fd0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373008#discussion_r2280065020
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/probe-rs-udev-rules/package.nix b/pkgs/by-name/pr/probe-rs-udev-rules/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  # There is no versioning scheme upstream, so we set this to the date of the commit that most
> +  # recently changed the udev rules.
> +  version = "0-unstable-2024-02-25";
> +
> +  src = fetchurl {
> +    url = "https://github.com/probe-rs/webpage/raw/c8dbcf00cef641117578aa3eccd26541b0e259f6/src/static/files/69-probe-rs.rules";
> +    sha256 = "sha256-SdwESnOuvOKMsTvxyA5c4UwtcS3kU33SlNttepMm7HY=";

```suggestion
    hash = "sha256-SdwESnOuvOKMsTvxyA5c4UwtcS3kU33SlNttepMm7HY=";
```
use hash for sri hash
