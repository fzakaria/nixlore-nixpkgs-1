From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: bump deps and add more logging
Date: Sun, 06 Jul 2025 01:22:03 +0000
Message-ID: <422798.rc2187879014@nixpkgs.nixlore.dev>
In-Reply-To: <422798.patch.c776e574d4da@nixpkgs.nixlore.dev>
References: <422798@nixpkgs.nixlore.dev> <422798.patch.c776e574d4da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422798#discussion_r2187879014
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1115,6 +1134,7 @@ won't take effect until you reboot the system.
>      let mut units_to_reload = map_from_list_file(RELOAD_LIST_FILE);
>  
>      let dbus_conn = LocalConnection::new_system().context("Failed to open dbus connection")?;
> +

Unrelated formatting change?
