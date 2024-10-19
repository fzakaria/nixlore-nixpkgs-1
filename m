From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: 2022.3.0 -> 2023.3.0
Date: Sat, 19 Oct 2024 22:57:21 +0000
Message-ID: <267171.rc1807499419@nixpkgs.nixlore.dev>
In-Reply-To: <267171.patch.b920d24215e6@nixpkgs.nixlore.dev>
References: <267171@nixpkgs.nixlore.dev> <267171.patch.b920d24215e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267171#discussion_r1807499419
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
> @@ -18,14 +18,14 @@
> [...]
>  
>    aruco = callPackage ./aruco.nix {};
>  
>    # license.txt inside the zip file is MIT
>    xplaneSdk = fetchzip {
> -    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sample_templates/XPSDK303.zip";
> -    sha256 = "11wqjsr996c5qhiv2djsd55gc373a9qcq30dvc6rhzm0fys42zba";
> +    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sample_templates/XPSDK401.zip";

the url should be
`+    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sdk_zip_files/XPSDK401.zip";`
