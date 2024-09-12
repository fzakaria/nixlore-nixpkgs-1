From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{14,15,16,17}.lldb: use SWIG 4; swig3: drop
Date: Thu, 12 Sep 2024 16:17:33 +0000
Message-ID: <341384.rc1757192039@nixpkgs.nixlore.dev>
In-Reply-To: <341384.patch.44e6a1456fc0@nixpkgs.nixlore.dev>
References: <341384@nixpkgs.nixlore.dev> <341384.patch.44e6a1456fc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341384#discussion_r1757192039
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1482,6 +1482,9 @@ mapAliases ({
>    swift-im = throw "swift-im has been removed as it is unmaintained and depends on deprecated Python 2 / Qt WebKit"; # Added 2023-01-06
>    swig1 = throw "swig1 has been removed as it is obsolete"; # Added 2024-08-23
>    swig2 = throw "swig2 has been removed as it is obsolete"; # Added 2024-08-23
> +  swig3 = throw "swig3 has been removed as it is obsolete"; # Added 2024-09-12
> +  swig4 = swig; # Added 2024-09-12

A bit curious about the rationale for making `swig4` an alias rather than leaving it as a definition in `all-packages.nix`?
