From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Enable systemd-firstboot
Date: Wed, 05 Mar 2025 11:26:08 +0000
Message-ID: <387265.rc1981208625@nixpkgs.nixlore.dev>
In-Reply-To: <387265.patch.7f3f0fafcd7c@nixpkgs.nixlore.dev>
References: <387265@nixpkgs.nixlore.dev> <387265.patch.7f3f0fafcd7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387265#discussion_r1981208625
X-GitHub-Login: bjornfor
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

So that comment was wrong? If so please explain (in the commit message).
