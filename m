From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package s3scanner
Date: Fri, 05 Jan 2024 09:03:03 +0000
Message-ID: <278867.rc1442639109@nixpkgs.nixlore.dev>
In-Reply-To: <278867.patch.2208511ab5f3@nixpkgs.nixlore.dev>
References: <278867@nixpkgs.nixlore.dev> <278867.patch.2208511ab5f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278867#discussion_r1442639109
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s3/s3scanner/package.nix b/pkgs/by-name/s3/s3scanner/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    description = "Scan for misconfigured S3 buckets across S3-compatible APIs";
> +    downloadPage = "https://github.com/sa7mon/S3Scanner/releases/tag/v${version}";
> +    homepage = "https://github.com/sa7mon/s3scanner";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lavafroth ];
> +    mainProgram = "s3scanner";
> +    platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

This might be build-able on Windows and other operating systems as well. Consider one of the predefined defaults over at [lib/systems/plaforms.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/platforms.nix)
