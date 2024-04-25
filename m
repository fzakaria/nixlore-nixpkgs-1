From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rimsort: init at 1.0.6.2-hf-unstable-2024-04-26
Date: Thu, 25 Apr 2024 15:11:21 +0000
Message-ID: <304943.rc1579676836@nixpkgs.nixlore.dev>
In-Reply-To: <304943.rc1569927518@nixpkgs.nixlore.dev>
References: <304943@nixpkgs.nixlore.dev> <304943.rc1569927518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304943#discussion_r1579676836
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  lib,
> +  python3,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "rimsort";
> +  version = "unstable-2024-04-15";

RimSort has [tags in a suitable format](https://github.com/RimSort/RimSort/tags), so `0` is wrong. `1.0.6.2-hf-unstable-<et cetera>` should be used. Checked by letting `unstableGitUpdater` do a bump via https://github.com/NixOS/nixpkgs/pull/280501.

![image](https://github.com/NixOS/nixpkgs/assets/23431373/a5055cd0-5876-42c7-974f-bf85ad93edd7)
