From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Enable systemd-firstboot
Date: Wed, 05 Mar 2025 13:14:18 +0000
Message-ID: <387265.rc1981373438@nixpkgs.nixlore.dev>
In-Reply-To: <387265.rc1981208625@nixpkgs.nixlore.dev>
References: <387265@nixpkgs.nixlore.dev> <387265.rc1981208625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387265#discussion_r1981373438
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -108,8 +108,7 @@
>    withDocumentation ? true,
>    withEfi ? stdenv.hostPlatform.isEfi,
>    withFido2 ? true,
> -  # conflicts with the NixOS /etc management
> -  withFirstboot ? false,
> +  withFirstboot ? true,

Thanks for your feedback, done!
