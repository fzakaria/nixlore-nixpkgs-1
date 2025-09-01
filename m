From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Mon, 01 Sep 2025 02:04:12 +0000
Message-ID: <414394.rc2312755366@nixpkgs.nixlore.dev>
In-Reply-To: <414394.rc2205593764@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev> <414394.rc2205593764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#discussion_r2312755366
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/refind/refind-install.py b/nixos/modules/system/boot/loader/refind/refind-install.py
> @@ -0,0 +1,344 @@
> [...]
> +        for dir, dirs, files in os.walk(refind_dir, topdown=True):
> +            for file in files:
> +                paths[os.path.join(dir, file)] = False
> +
> +    profiles = [('system', get_gens())]
> +
> +    for profile in get_profiles():
> +        profiles += (profile, get_gens(profile))

Done
