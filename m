From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdicom: init at 1.0.5
Date: Sat, 02 Dec 2023 18:06:03 +0000
Message-ID: <263214.rc1412848105@nixpkgs.nixlore.dev>
In-Reply-To: <263214.rc1373384832@nixpkgs.nixlore.dev>
References: <263214@nixpkgs.nixlore.dev> <263214.rc1373384832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263214#discussion_r1412848105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdicom/default.nix b/pkgs/development/libraries/libdicom/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  mesonFlags = [ "-Dtests=false" ];
> +
> +  meta = with lib; {
> +    description = "C library for reading DICOM files";
> +    homepage = "https://github.com/ImagingDataCommons/libdicom";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lromor ];
> +    platforms = platforms.unix;

Having unix here is fine, there are not high tier platforms outside of it anyway.
