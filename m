From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rs-tftpd: init at 0.2.12
Date: Tue, 19 Mar 2024 14:27:45 +0000
Message-ID: <295753.rc1530486311@nixpkgs.nixlore.dev>
In-Reply-To: <295753.patch.f54aaa5ba85f@nixpkgs.nixlore.dev>
References: <295753@nixpkgs.nixlore.dev> <295753.patch.f54aaa5ba85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295753#discussion_r1530486311
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rs-tftpd/package.nix b/pkgs/by-name/rs/rs-tftpd/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  cargoHash = "sha256-KQS+cS21diJdEUM1+S5DXf86B44mEkSMXhfcIPA3t20=";
> +
> +  meta = with lib; {
> +    description = "TFTP Server Daemon implemented in Rust";
> +    homepage = "https://github.com/altugbakan/rs-tftpd";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    mainProgram = "rs-tftpd";

```suggestion
    mainProgram = "tftpd";
```

```
─❯ eza -l result/bin/
.r-xr-xr-x 737k root 31 Dec  1969 tftpd
```
