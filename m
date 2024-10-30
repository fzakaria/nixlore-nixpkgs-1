From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] darwin: set the minimum version to macOS 11.3; nixos/doc/rl-2505: announce macOS version support policy
Date: Wed, 30 Oct 2024 04:37:51 +0000
Message-ID: <352129.rc1821861850@nixpkgs.nixlore.dev>
In-Reply-To: <352129.patch.7b3dd230da3f@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev> <352129.patch.7b3dd230da3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129#discussion_r1821861850
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/meson.build.in
> @@ -4,8 +4,6 @@
>  # Project settings
>  project('adv_cmds', 'c', 'cpp', version : '@version@')
>  
> -sdk_version = get_option('sdk_version')

can delete the file `meson.options` too
