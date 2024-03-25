From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epub-thumbnailer: init at unstable-2024-03-16
Date: Mon, 25 Mar 2024 07:56:42 +0000
Message-ID: <298771.rc1537170592@nixpkgs.nixlore.dev>
In-Reply-To: <298771.patch.8a085eb56fd0@nixpkgs.nixlore.dev>
References: <298771@nixpkgs.nixlore.dev> <298771.patch.8a085eb56fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298771#discussion_r1537170592
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epub-thumbnailer/package.nix b/pkgs/by-name/ep/epub-thumbnailer/package.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, python3
> +, fetchFromGitHub
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "epub-thumbnailer";
> +  version = "unstable-2024-03-16";

We swicht to prefixing unstable versions with the latest realesed version and in case none was released yet with 0.

```suggestion
  version = "0-unstable-2024-03-16";
```
