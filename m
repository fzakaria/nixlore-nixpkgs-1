From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surfer: init at v0.2.0
Date: Thu, 04 Jul 2024 16:13:19 +0000
Message-ID: <320993.rc1665890673@nixpkgs.nixlore.dev>
In-Reply-To: <320993@nixpkgs.nixlore.dev>
References: <320993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320993#discussion_r1665890673
X-GitHub-Login: Guanran928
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

Hi, considering adding a maintainer?
