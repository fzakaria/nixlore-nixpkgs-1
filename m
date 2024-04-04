From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] power-profiles-daemon: 0.20 -> 0.21
Date: Thu, 04 Apr 2024 07:50:15 +0000
Message-ID: <301466.rc1551104787@nixpkgs.nixlore.dev>
In-Reply-To: <301466.patch.ba0f5fd90809@nixpkgs.nixlore.dev>
References: <301466@nixpkgs.nixlore.dev> <301466.patch.ba0f5fd90809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301466#discussion_r1551104787
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/power-profiles-daemon/default.nix b/pkgs/os-specific/linux/power-profiles-daemon/default.nix
> @@ -53,12 +54,16 @@ stdenv.mkDerivation rec {
>        pygobject3
>        dbus-python
>        python-dbusmock
> +      pylint

We tend to skip linters since they are typically meant for development, run by CI and constantly evolving.

**Edit**: will need to be disabled https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/compare/0.20...0.21#ca9bb7eff80503c97c83505e8acea4002fd87ac6_12_11
