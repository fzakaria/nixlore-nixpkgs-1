From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] joycond-cemuhook: init at unstable-2023-08-09
Date: Mon, 30 Oct 2023 19:19:11 +0000
Message-ID: <264419.rc1376702102@nixpkgs.nixlore.dev>
In-Reply-To: <264419@nixpkgs.nixlore.dev>
References: <264419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264419#discussion_r1376702102
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/joycond-cemuhook/default.nix b/pkgs/os-specific/linux/joycond-cemuhook/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    dbus-python
> +    evdev
> +    pyudev
> +    termcolor
> +    setuptools
> +    setuptools-git-versioning
> +    setuptools-git

These should be in nativeBuildInputs.
