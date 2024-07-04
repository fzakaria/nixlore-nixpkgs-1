From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surfer: init at v0.2.0
Date: Thu, 04 Jul 2024 16:18:57 +0000
Message-ID: <320993.rc1665894593@nixpkgs.nixlore.dev>
In-Reply-To: <320993.rc1665890673@nixpkgs.nixlore.dev>
References: <320993@nixpkgs.nixlore.dev> <320993.rc1665890673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320993#discussion_r1665894593
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "An Extensible and Snappy Waveform Viewer";
> +    homepage = "http://surfer-project.org/";
> +    license = lib.licenses.eupl12;
> +    maintainers = [];

I can add myself since I use it regularly but I am not sure which files I need to modify in the nixpkgs repo to add myself as a maintainer. Or If I am qualified to become one.

If it isn't much can you help with Github review suggestions?
