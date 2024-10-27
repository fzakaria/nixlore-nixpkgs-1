From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Sun, 27 Oct 2024 09:03:53 +0000
Message-ID: <316266.rc1818016899@nixpkgs.nixlore.dev>
In-Reply-To: <316266.r2397357352@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.r2397357352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1818016899
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/meteorology/supercell-wx/patches/use-find-package.patch b/pkgs/applications/science/meteorology/supercell-wx/patches/use-find-package.patch
> @@ -0,0 +1,129 @@
> [...]
> ++find_package(Boost REQUIRED COMPONENTS iostreams)
> ++find_package(BZip2)
> + find_package(cpr)
> + find_package(LibXml2)
> + find_package(re2)
> + find_package(spdlog)
> ++find_package(date)
> ++find_package(OpenSSL COMPONENTS Crypto)

So.. how does upstream build without these libraries? Just wondering
