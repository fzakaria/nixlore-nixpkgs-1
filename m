From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:38:43 +0000
Message-ID: <346043.rc1786943571@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.4624bd7959a6@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.4624bd7959a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786943571
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/meson.build.in
> @@ -0,0 +1,220 @@
> [...]
> +executable(
> +    'locale',
> +    install : true,
> +    sources : ['locale/locale.cc'],
> +)
> +install_man('locale/locale.1')
> +
> +# TODO(@reckenrode) Requires Perl. Needs separate packaging.

No. See the update to the macOS 15 version. It replaces the Perl script with a C program.
