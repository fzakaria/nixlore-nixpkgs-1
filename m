From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 17:03:59 +0000
Message-ID: <263462.rc1373481901@nixpkgs.nixlore.dev>
In-Reply-To: <263462.patch.996cf6ac5669@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.patch.996cf6ac5669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1373481901
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/non-switchable-systems.section.md b/nixos/doc/manual/development/non-switchable-systems.section.md
> @@ -0,0 +1,9 @@
> [...]
> +
> +In certain systems most notably image based appliances, updates are handled
> +outside the system. This means that you do not need to re-build your
> +configuration on the system itself anymore.
> +
> +If you want to build such a system, you can exclude all the tools for
> +re-building from your system by setting `config.system.switch.enable = false;`.
> +Removing these tools makes the image lighter and slightly more secure.

What about the profile?
